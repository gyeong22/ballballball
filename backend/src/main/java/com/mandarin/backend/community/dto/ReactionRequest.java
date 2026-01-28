package com.mandarin.backend.community.dto;

import com.mandarin.backend.community.entity.ReactionType;

public class ReactionRequest {

    private ReactionType type;

    protected ReactionRequest() {}

    public ReactionRequest(ReactionType type) {
        this.type = type;
    }

    public ReactionType getType() { return type; }
}
