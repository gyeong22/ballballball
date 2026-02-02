import os
import numpy as np
import pandas as pd
import lightgbm as lgb
import joblib

RANDOM_SEED = 42

FEATURES = [
    "sim_user_meeting_profile",
    "sim_user_meeting_content",
    "meeting_profile_count",
    "meeting_age_hours",
    "remaining_slots",
]

def sigmoid(x: np.ndarray) -> np.ndarray:
    return 1 / (1 + np.exp(-x))

def make_bootstrap_data(n_rows: int = 200_000, seed: int = RANDOM_SEED) -> pd.DataFrame:
    rng = np.random.default_rng(seed)

    sim_p = rng.beta(2.0, 2.0, size=n_rows)  # 0~1, 중간값 많게
    sim_c = rng.beta(2.0, 2.0, size=n_rows)

    profile_cnt = rng.integers(0, 15, size=n_rows)          # 0~14
    age_hours = rng.gamma(shape=2.0, scale=12.0, size=n_rows)  # 평균 24h 근처, 긴 꼬리
    age_hours = np.clip(age_hours, 0, 240)                  # 0~240h

    remaining = rng.integers(0, 10, size=n_rows)            # 0~9

    df = pd.DataFrame({
        "sim_user_meeting_profile": sim_p,
        "sim_user_meeting_content": sim_c,
        "meeting_profile_count": profile_cnt,
        "meeting_age_hours": age_hours,
        "remaining_slots": remaining,
    })

    # ---- "그럴듯한" 정답 확률 생성(휴리스틱) ----
    # 1) 유사도는 핵심 (profile에 더 가중치)
    sim = 0.65 * df["sim_user_meeting_profile"].values + 0.35 * df["sim_user_meeting_content"].values

    # 2) 너무 오래된 모임은 불리 (72h 넘어가면 급격히 감소)
    age = df["meeting_age_hours"].values
    age_penalty = np.where(age <= 72, 0.0, -0.8 * (age - 72) / 72)  # 72~144h에서 -0.8까지

    # 3) 자리 없으면 거의 불가능
    remaining_slots = df["remaining_slots"].values
    slot_bonus = np.where(remaining_slots > 0, 0.15, -2.0)

    # 4) profile_count가 0이면 신뢰도 낮음(약한 패널티), 너무 많으면 약간 가산
    pc = df["meeting_profile_count"].values
    profile_bonus = np.where(pc == 0, -0.15, np.where(pc >= 5, 0.08, 0.0))

    # 최종 logit 구성
    logit = (
        3.0 * (sim - 0.5)      # 유사도 중심 (0.5 기준)
        + slot_bonus
        + age_penalty
        + profile_bonus
        - 0.1                  # 전체 base rate 조절
    )

    p = sigmoid(logit)

    # 라벨 샘플링(확률 기반)
    y = rng.binomial(1, p, size=n_rows)

    df["label"] = y

    # 가중치: positive를 조금 더 크게(초기 모델이 긍정 신호를 더 잘 따라가게)
    df["weight"] = np.where(df["label"] == 1, 2.0, 1.0)

    return df

def train_and_save(df: pd.DataFrame, model_path: str):
    X = df[FEATURES]
    y = df["label"]
    w = df["weight"]

    # train/valid split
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
        num_boost_round=2000,
        valid_sets=[lgb_train, lgb_valid],
        valid_names=["train", "valid"],
        callbacks=[
            lgb.early_stopping(stopping_rounds=50),
        ],
    )

    os.makedirs(os.path.dirname(model_path), exist_ok=True)
    joblib.dump(
        {"model": model, "features": FEATURES, "version": "bootstrap_v1"},
        model_path
    )
    print(f"Saved model to: {model_path}")
    print("Best iteration:", model.best_iteration)

if __name__ == "__main__":
    out_path = os.environ.get("MODEL_PATH", "./models/model.pkl")
    df = make_bootstrap_data(n_rows=200_000)
    train_and_save(df, out_path)
