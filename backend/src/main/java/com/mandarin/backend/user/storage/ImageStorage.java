package com.mandarin.backend.user.storage;

import org.springframework.web.multipart.MultipartFile;

public interface ImageStorage {
    String uploadProfileImage(Long userId, MultipartFile file);
}
