package com.mandarin.backend.recommendation.util;

public final class VectorUtil {
    private VectorUtil() {}

    // u_new = (1-alpha)*u_old + sign*alpha*p
    // ema를 적용해서 유저 벡터 업데이트(게시글, 동행 신청에서 사용): 최근 값에 더 큰 가중치
    public static float[] emaUpdate(float[] uOld, float[] p, double alpha, int sign) {
        if (uOld == null || uOld.length == 0) {
            float[] base = copy(p);
            if (sign < 0) {
                for (int i = 0; i < base.length; i++) base[i] = -base[i];
            }
            // 정규화해서 return
            return l2Normalize(base);
        }

        if (uOld.length != p.length) {
            throw new IllegalArgumentException("Vector dimension mismatch");
        }
        int n = uOld.length;

        float[] out = new float[n];
        double a = alpha;
        double oneMinus = 1.0 - a;
        double s = sign;

        for (int i = 0; i < n; i++) {
            out[i] = (float) (oneMinus * uOld[i] + (a * s) * p[i]);
        }
        return l2Normalize(out);
    }

    // u_new = normalize(u_old + beta * weight * v)
    // 가중치 있는 값으로 유저 벡터 업데이트(동행 후기 별점에서 사용: 1~5, 3 이하는 마이너스로, ema 적용 안함)
    public static float[] weightedUpdate(float[] uOld, float[] v, double beta, double weight) {
        if (v == null || v.length == 0) return uOld;

        if (uOld == null || uOld.length == 0) {
            float[] out = copy(v);
            double k = beta * weight;
            for (int i = 0; i < out.length; i++) out[i] = (float) (k * out[i]);
            return l2Normalize(out);
        }

        int n = Math.min(uOld.length, v.length);
        float[] out = new float[n];
        double k = beta * weight;

        for (int i = 0; i < n; i++) {
            out[i] = (float) (uOld[i] + k * v[i]);
        }
        return l2Normalize(out);
    }

    // 정규화
    public static float[] l2Normalize(float[] x) {
        double sumSq = 0.0;
        for (float v : x) sumSq += (double) v * v;
        if (sumSq == 0.0) return x;
        double inv = 1.0 / Math.sqrt(sumSq);
        for (int i = 0; i < x.length; i++) x[i] = (float) (x[i] * inv);
        return x;
    }

    // 코사인 유사도 계싼
    public static double cosine01(float[] a, float[] b) {
        if (a == null || b == null) return 0.0;
        int n = Math.min(a.length, b.length);
        if (n == 0) return 0.0;

        double dot = 0, na = 0, nb = 0;
        for (int i = 0; i < n; i++) {
            dot += (double)a[i] * b[i];
            na  += (double)a[i] * a[i];
            nb  += (double)b[i] * b[i];
        }
        if (na == 0 || nb == 0) return 0.0;

        double cos = dot / (Math.sqrt(na) * Math.sqrt(nb));
        double s = (cos + 1.0) / 2.0;
        if (s < 0) return 0.0;
        if (s > 1) return 1.0;
        return s;
    }

    public static float[] copy(float[] x) {
        float[] out = new float[x.length];
        System.arraycopy(x, 0, out, 0, x.length); // 지정된 위치부터 원하는 길이만큼 복사, 효율 좋대요
        return out;
    }
}
