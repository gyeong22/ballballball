package com.mandarin.backend.notification.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.notification.dto.FcmTokenRequest;
import com.mandarin.backend.notification.dto.NotificationResponse;
import com.mandarin.backend.notification.service.NotificationService;
import com.mandarin.backend.security.principal.UserPrincipal;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/notifications")
public class NotificationController {

    private final NotificationService notificationService;
    private final UserRepository userRepository;

    @GetMapping
    public ApiResponse<List<NotificationResponse>> getNotifications(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestParam(required = false) Long cursor,
            @RequestParam(defaultValue = "20") int size
    ) {
        return ApiResponse.success(
                notificationService.getNotifications(principal.getUserId(), cursor, size)
        );
    }

    @GetMapping("/unread-count")
    public ApiResponse<Long> getUnreadCount(
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        return ApiResponse.success(
                notificationService.getUnreadCount(principal.getUserId())
        );
    }

    @PatchMapping("/{notificationId}/read")
    public ApiResponse<Void> markAsRead(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long notificationId
    ) {
        notificationService.markAsRead(principal.getUserId(), notificationId);
        return ApiResponse.success(null);
    }

    @PatchMapping("/read-all")
    public ApiResponse<Void> markAllAsRead(
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        notificationService.markAllAsRead(principal.getUserId());
        return ApiResponse.success(null);
    }

    @PostMapping("/fcm-token")
    public ApiResponse<Void> registerFcmToken(
            @AuthenticationPrincipal UserPrincipal principal,
            @Valid @RequestBody FcmTokenRequest request
    ) {
        User user = userRepository.findById(principal.getUserId())
                .orElseThrow(() -> new IllegalArgumentException("사용자를 찾을 수 없습니다."));
        user.setFcmToken(request.getToken());
        userRepository.save(user);
        return ApiResponse.success(null);
    }

    @DeleteMapping("/fcm-token")
    public ApiResponse<Void> deleteFcmToken(
            @AuthenticationPrincipal UserPrincipal principal
    ) {
        User user = userRepository.findById(principal.getUserId())
                .orElseThrow(() -> new IllegalArgumentException("사용자를 찾을 수 없습니다."));
        user.setFcmToken(null);
        userRepository.save(user);
        return ApiResponse.success(null);
    }
}
