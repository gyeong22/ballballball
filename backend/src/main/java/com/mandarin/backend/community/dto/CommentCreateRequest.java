package com.mandarin.backend.community.dto;

public class CommentCreateRequest {

    private String content;

    protected CommentCreateRequest() {}

    public CommentCreateRequest(String content) {
        this.content = content;
    }

    public String getContent() { return content; }
}
