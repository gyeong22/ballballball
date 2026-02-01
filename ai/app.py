import os
import joblib
import numpy as np
from flask import Flask, request, jsonify

# 모델 경로
MODEL_PATH = os.environ.get("MODEL_PATH", "./models/model.pkl")

# 모델 로드
bundle = joblib.load(MODEL_PATH)
MODEL = bundle["model"]
FEATURES = bundle["features"]
VERSION = bundle.get("version", "unknown")

app = Flask(__name__)

@app.get("/health")
def health():
    return jsonify({
        "ok": True,
        "model_version": VERSION
    })

@app.post("/score")
def score():
    payload = request.get_json(force=True)

    items = payload.get("items", [])
    if not items:
        return jsonify({"items": []})

    companion_ids = []
    rows = []

    for it in items:
        cid = it.get("companion_id")
        feats = it.get("features", {})
        companion_ids.append(cid)
        rows.append([float(feats.get(f, 0.0)) for f in FEATURES])

    X = np.array(rows, dtype=np.float32)
    scores = MODEL.predict(X)

    resp = [
        {"companion_id": cid, "score": float(score)}
        for cid, score in zip(companion_ids, scores)
    ]

    return jsonify({
        "model_version": VERSION,
        "items": resp
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
