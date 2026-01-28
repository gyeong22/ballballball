package com.mandarin.backend.community.service;

import com.mandarin.backend.community.dto.ReactionRequest;
import com.mandarin.backend.community.dto.ReactionResponse;
import com.mandarin.backend.community.dto.ReactionToggleResponse;

public interface ReactionService {
    ReactionToggleResponse toggleReaction(Long userId, Long postId, ReactionRequest request);
    ReactionResponse getMyReaction(Long userId, Long postId);
}
