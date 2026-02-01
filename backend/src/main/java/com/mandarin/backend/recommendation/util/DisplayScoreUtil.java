package com.mandarin.backend.recommendation.util;


public class DisplayScoreUtil {
    private DisplayScoreUtil() {}

    public static double toPct(Double x) {
        if (x == null || Double.isNaN(x) || Double.isInfinite(x)) return 0;
        double clamped = Math.max(0.0, Math.min(1.0, x));
        return clamped * 100.0;
    }

    public static double toPct(double x) {
        if (Double.isNaN(x) || Double.isInfinite(x)) return 0;
        double clamped = Math.max(0.0, Math.min(1.0, x));
        return clamped * 100.0;
    }
}
