package com.mandarin.backend.ticket.dto;
public record OcrLineDto(
        String text,
        BoundingBox bbox,
        Double confidence
) {
    public record BoundingBox(
            int x,
            int y,
            int width,
            int height
    ) {}
}