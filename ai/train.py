import os
import time
from pathlib import Path
from datetime import datetime, timedelta, timezone

import numpy as np
import pandas as pd
import lightgbm as lgb
import joblib

# ------------------------------------------------------------
# CONFIG
# ------------------------------------------------------------
RANDOM_SEED = 42

FEATURES = [
    "sim_user_meeting_profile",
    "sim_user_meeting_content",
    "meeting_profile_count",
    "meeting_age_hours",
    "remaining_slots",
]

DEFAULT_LABEL_WINDOW_HOURS = 24
DEFAULT_MIN_ROWS = 2000
DEFAULT_TRAIN_DAYS = 1  # 최근 N일 impression을 학습에 사용

PG_DSN = os.environ.get("PG_DSN")

MODEL_DIR = Path(os.environ.get("MODEL_DIR", "./models"))
MODEL_PATH = Path(os.environ.get("MODEL_PATH", str(MODEL_DIR / "model.pkl")))


# ------------------------------------------------------------
# DB CONNECTOR (psycopg3 preferred, fallback psycopg2)
# ------------------------------------------------------------
def connect_db():
    if not PG_DSN:
        raise RuntimeError("PG_DSN env var is required")

    try:
        import psycopg  # psycopg3
        return psycopg.connect(PG_DSN)
    except Exception:
        try:
            import psycopg2  # psycopg2
            return psycopg2.connect(PG_DSN)
        except Exception as e:
            raise RuntimeError("Failed to import/connect with psycopg/psycopg2") from e


# ------------------------------------------------------------
# TIME RANGE: default = "yesterday UTC", or "last N days"
# ------------------------------------------------------------
def default_since_until_utc(train_days: int) -> tuple[datetime, datetime]:
    now = datetime.now(timezone.utc)
    # yesterday 00:00 UTC
    base = (now - timedelta(days=1)).replace(hour=0, minute=0, second=0, microsecond=0)
    since = base - timedelta(days=max(0, train_days - 1))
    until = base + timedelta(days=1)
    return since, until


# ------------------------------------------------------------
# SQL: training data from recommend_impression snapshot + action_log
# label = 1 if click exists within window after impression.created_at
# IMPORTANT: impression already has snapshot features
# ------------------------------------------------------------
TRAIN_SQL = """
WITH imp AS (
  SELECT
    ri.request_id,
    ri.session_id,
    ri.user_id,
    ri.companion_id,
    ri.position,
    ri.algo_version,
    ri.created_at AS impression_at,

    ri.sim_user_meeting_profile,
    ri.sim_user_meeting_content,
    ri.meeting_profile_count,
    ri.meeting_age_hours,
    ri.remaining_slots,
    ri.fit_score
  FROM recommend_impression ri
  WHERE ri.created_at >= %(since)s
    AND ri.created_at <  %(until)s
),
click_act AS (
  SELECT
    i.request_id,
    i.user_id,
    i.companion_id,
    1 AS clicked
  FROM imp i
  JOIN recommendation_action_log ral
    ON ral.request_id   = i.request_id
   AND ral.user_id      = i.user_id
   AND ral.companion_id = i.companion_id
   AND ral.action_type  = 'CLICK'
   AND ral.created_at  >= i.impression_at
   AND ral.created_at  <  i.impression_at + (%(label_window_hours)s || ' hours')::interval
  GROUP BY i.request_id, i.user_id, i.companion_id
)
SELECT
  i.sim_user_meeting_profile,
  i.sim_user_meeting_content,
  i.meeting_profile_count,
  i.meeting_age_hours,
  i.remaining_slots,

  CASE WHEN c.clicked IS NULL THEN 0 ELSE 1 END AS label,
  CASE WHEN c.clicked IS NULL THEN 1.0 ELSE 2.0 END AS weight

FROM imp i
LEFT JOIN click_act c
  ON c.request_id = i.request_id
 AND c.user_id = i.user_id
 AND c.companion_id = i.companion_id;
"""


def fetch_training_data(
    since: datetime,
    until: datetime,
    label_window_hours: int,
) -> pd.DataFrame:
    with connect_db() as conn:
        df = pd.read_sql(
            TRAIN_SQL,
            conn,
            params={
                "since": since,
                "until": until,
                "label_window_hours": int(label_window_hours),
            },
        )
    return df


# ------------------------------------------------------------
# MODEL IO
# ------------------------------------------------------------
def load_existing_bundle(model_path: Path):
    if not model_path.exists():
        return None

    bundle = joblib.load(model_path)
    if "model" not in bundle or "features" not in bundle:
        raise RuntimeError(f"Invalid model bundle at {model_path}")

    if bundle["features"] != FEATURES:
        raise RuntimeError(
            "FEATURES mismatch between training script and existing model bundle.\n"
            f"existing={bundle['features']}\n"
            f"current ={FEATURES}\n"
            "Fix FEATURES list or retrain from scratch."
        )
    return bundle


def atomic_replace(src: Path, dst: Path):
    dst.parent.mkdir(parents=True, exist_ok=True)
    src.replace(dst)


def save_bundle_with_snapshot(model, version: str, model_dir: Path, latest_path: Path):
    model_dir.mkdir(parents=True, exist_ok=True)

    ts = time.strftime("%Y%m%d_%H%M%S", time.gmtime())
    snapshot_name = f"model_{version}_{ts}.pkl"
    snapshot_path = model_dir / snapshot_name

    tmp_snapshot = model_dir / (snapshot_name + ".tmp")
    tmp_latest = model_dir / "model.pkl.tmp"

    bundle = {"model": model, "features": FEATURES, "version": version}

    joblib.dump(bundle, tmp_snapshot)
    atomic_replace(tmp_snapshot, snapshot_path)

    joblib.dump(bundle, tmp_latest)
    atomic_replace(tmp_latest, latest_path)

    print(f"[OK] snapshot saved: {snapshot_path}")
    print(f"[OK] latest updated : {latest_path}")


# ------------------------------------------------------------
# TRAIN
# - warm start with init_model=prev_model if exists
# - guardrails: min rows, sanity checks
# ------------------------------------------------------------
def sanitize_df(df: pd.DataFrame) -> pd.DataFrame:
    # ensure columns exist
    required = FEATURES + ["label", "weight"]
    for c in required:
        if c not in df.columns:
            raise RuntimeError(f"Missing column: {c}")

    # safe types & clamps
    df = df.copy()

    df["sim_user_meeting_profile"] = df["sim_user_meeting_profile"].astype(float).clip(0.0, 1.0).fillna(0.0)
    df["sim_user_meeting_content"] = df["sim_user_meeting_content"].astype(float).clip(0.0, 1.0).fillna(0.0)

    df["meeting_profile_count"] = df["meeting_profile_count"].fillna(0).astype(int).clip(lower=0)
    df["meeting_age_hours"] = df["meeting_age_hours"].fillna(0.0).astype(float).clip(0.0, 24.0 * 30.0)
    df["remaining_slots"] = df["remaining_slots"].fillna(0).astype(int).clip(lower=0)

    df["label"] = df["label"].fillna(0).astype(int)
    df["weight"] = df["weight"].fillna(1.0).astype(float)

    return df


def train_daily(df: pd.DataFrame, prev_model=None):
    df = sanitize_df(df)

    X = df[FEATURES]
    y = df["label"]
    w = df["weight"]

    # shuffle for split stability
    idx = np.arange(len(df))
    rng = np.random.default_rng(RANDOM_SEED)
    rng.shuffle(idx)
    X = X.iloc[idx]
    y = y.iloc[idx]
    w = w.iloc[idx]

    # split
    n = len(df)
    split = int(n * 0.9)
    X_train, X_valid = X.iloc[:split], X.iloc[split:]
    y_train, y_valid = y.iloc[:split], y.iloc[split:]
    w_train, w_valid = w.iloc[:split], w.iloc[split:]

    lgb_train = lgb.Dataset(X_train, label=y_train, weight=w_train)
    lgb_valid = lgb.Dataset(X_valid, label=y_valid, weight=w_valid)

    params = {
        "objective": "binary",
        "metric": ["auc", "binary_logloss"],
        "learning_rate": 0.05,
        "num_leaves": 31,
        "min_data_in_leaf": 200,
        "feature_fraction": 0.9,
        "bagging_fraction": 0.9,
        "bagging_freq": 1,
        "lambda_l2": 1.0,
        "seed": RANDOM_SEED,
        "verbose": -1,
    }

    model = lgb.train(
        params,
        lgb_train,
        num_boost_round=500,  # daily incremental
        valid_sets=[lgb_train, lgb_valid],
        valid_names=["train", "valid"],
        init_model=prev_model,  # ✅ 이어학습
        callbacks=[lgb.early_stopping(stopping_rounds=50)],
    )

    return model


# ------------------------------------------------------------
# MAIN
# ------------------------------------------------------------
def main():
    label_window_hours = int(os.environ.get("LABEL_WINDOW_HOURS", DEFAULT_LABEL_WINDOW_HOURS))
    min_rows = int(os.environ.get("MIN_TRAIN_ROWS", DEFAULT_MIN_ROWS))
    train_days = int(os.environ.get("TRAIN_DAYS", DEFAULT_TRAIN_DAYS))

    since, until = default_since_until_utc(train_days=train_days)
    print(f"[INFO] since={since.isoformat()} until={until.isoformat()} window={label_window_hours}h train_days={train_days}")

    df = fetch_training_data(since, until, label_window_hours=label_window_hours)

    rows = len(df)
    pos_rate = float(df["label"].mean()) if rows > 0 else 0.0
    print(f"[INFO] fetched rows={rows} pos_rate={pos_rate:.4f}")

    if rows < min_rows:
        print(f"[SKIP] too few rows ({rows} < {min_rows}). not training.")
        return

    prev_bundle = load_existing_bundle(MODEL_PATH)
    prev_model = prev_bundle["model"] if prev_bundle else None
    prev_version = prev_bundle.get("version") if prev_bundle else None
    print(f"[INFO] prev_model={'yes' if prev_model else 'no'} prev_version={prev_version}")

    new_model = train_daily(df, prev_model=prev_model)

    # 버전 이름: daily_YYYYMMDD (since 기준)
    version = f"daily_{since.strftime('%Y%m%d')}"
    save_bundle_with_snapshot(new_model, version=version, model_dir=MODEL_DIR, latest_path=MODEL_PATH)

    best_iter = getattr(new_model, "best_iteration", None)
    print(f"[INFO] best_iteration={best_iter}")


if __name__ == "__main__":
    main()
