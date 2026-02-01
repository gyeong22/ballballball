package com.mandarin.backend.community.dto;

public class PostCreateRequest {

    private Long categoryId;
    private String title;
    private String content;
    private java.util.List<String> images;

    protected PostCreateRequest() {}

    public PostCreateRequest(Long categoryId, String title, String content, java.util.List<String> images) {
        this.categoryId = categoryId;
        this.title = title;
        this.content = content;
        this.images = images;
    }

    public Long getCategoryId() { return categoryId; }
    public String getTitle() { return title; }
    public String getContent() { return content; }
    public java.util.List<String> getImages() { return images; }
}
