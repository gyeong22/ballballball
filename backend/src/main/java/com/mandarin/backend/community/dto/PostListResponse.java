package com.mandarin.backend.community.dto;

import java.util.List;

public class PostListResponse {
    private List<PostListItemResponse> items;
    private Long nextCursor;
    private boolean hasNext;

    public PostListResponse(List<PostListItemResponse> items, Long nextCursor, boolean hasNext) {
        this.items = items;
        this.nextCursor = nextCursor;
        this.hasNext = hasNext;
    }

    public List<PostListItemResponse> getItems() { return items; }
    public Long getNextCursor() { return nextCursor; }
    public boolean isHasNext() { return hasNext; }
}
