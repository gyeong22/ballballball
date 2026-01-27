package com.mandarin.backend.user.storage;

import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Component;
import org.springframework.web.multipart.MultipartFile;

import java.util.UUID;

@Component
@Primary
public class StubImageStorage implements ImageStorage {
    @Override
    public String uploadProfileImage(Long userId, MultipartFile file) {
        return "https://example.com/profile/" + userId + "/" + UUID.randomUUID();
    }
}
