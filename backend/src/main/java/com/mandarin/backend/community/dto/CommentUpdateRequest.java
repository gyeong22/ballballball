package com.mandarin.backend.community.dto;

public class CommentUpdateRequest {

    private String content;

    protected CommentUpdateRequest() {}

    public CommentUpdateRequest(String content) {
        this.content = content;
    }

    public String getContent() { return content; }
}
