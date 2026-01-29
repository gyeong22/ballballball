package com.mandarin.backend.community.dto;

import java.util.List;

public class CommentListResponse {
    private List<CommentResponse> items;
    private Long nextCursor;
    private boolean hasNext;

    public CommentListResponse(List<CommentResponse> items, Long nextCursor, boolean hasNext) {
        this.items = items;
        this.nextCursor = nextCursor;
        this.hasNext = hasNext;
    }

    public List<CommentResponse> getItems() { return items; }
    public Long getNextCursor() { return nextCursor; }
    public boolean isHasNext() { return hasNext; }
}
