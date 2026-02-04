package com.mandarin.backend.ticket.service.extract;

public record ExtractResult<T>(
        T value,
        double confidence,
        String evidence // 디버깅용(어떤 텍스트에서 뽑았는지)
) {
    public static <T> ExtractResult<T> empty() {
        return new ExtractResult<>(null, 0.0, null);
    }

    public boolean isPresent() {
        return value != null;
    }
}
