package com.mandarin.backend.common.media;

import com.mandarin.backend.chat.entity.ChatMessageImage;
import com.mandarin.backend.chat.repository.ChatMessageImageRepository;
import com.mandarin.backend.community.entity.PostMedia;
import com.mandarin.backend.community.entity.PostMediaType;
import com.mandarin.backend.community.repository.PostMediaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
@RequiredArgsConstructor
public class MediaAttachmentService {

    private static final int MAX_MEDIA_COUNT = 5;

    private final PostMediaRepository postMediaRepository;
    private final ChatMessageImageRepository chatMessageImageRepository;

    public void attachPostMedia(Long postId, List<String> mediaKeys) {
        List<String> keys = normalizeKeys(mediaKeys);
        validateMaxCount(keys);
        if (keys.isEmpty()) return;

        List<PostMedia> medias = new ArrayList<>();
        for (String key : keys) {
            PostMediaType type = resolvePostMediaType(key);
            medias.add(PostMedia.of(postId, type, key));
        }
        postMediaRepository.saveAll(medias);
    }

    public void attachChatImages(Long messageId, List<String> imageKeys) {
        List<String> keys = normalizeKeys(imageKeys);
        validateMaxCount(keys);
        if (keys.isEmpty()) return;

        List<ChatMessageImage> images = new ArrayList<>();
        for (String key : keys) {
            images.add(ChatMessageImage.of(messageId, key));
        }
        chatMessageImageRepository.saveAll(images);
    }

    private PostMediaType resolvePostMediaType(String key) {
        if (key == null) return PostMediaType.IMAGE;
        String lower = key.toLowerCase();
        if (lower.contains("/post/video/")) {
            return PostMediaType.VIDEO;
        }
        return PostMediaType.IMAGE;
    }

    private List<String> normalizeKeys(List<String> keys) {
        if (keys == null) return List.of();
        List<String> result = new ArrayList<>();
        for (String key : keys) {
            if (key == null || key.isBlank()) continue;
            result.add(key);
        }
        return result;
    }

    private void validateMaxCount(List<String> keys) {
        if (keys.size() > MAX_MEDIA_COUNT) {
            throw new IllegalArgumentException("TOO_MANY_MEDIA");
        }
    }
}
