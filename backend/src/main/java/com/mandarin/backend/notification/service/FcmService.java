package com.mandarin.backend.notification.service;

import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.messaging.FirebaseMessagingException;
import com.google.firebase.messaging.Message;
import com.google.firebase.messaging.Notification;
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

@Slf4j
@Service
@RequiredArgsConstructor
public class FcmService {

    private final UserRepository userRepository;

    public void send(NotificationEvent event) {
        User receiver = userRepository.findById(event.getReceiverId()).orElse(null);
        if (receiver == null || receiver.getFcmToken() == null) {
            log.debug("FCM token not found for userId={}", event.getReceiverId());
            return;
        }

        Message message = Message.builder()
                .setToken(receiver.getFcmToken())
                .setNotification(Notification.builder()
                        .setTitle(event.getType().name())
                        .setBody(event.getMessage())
                        .build())
                .putData("type", event.getType().name())
                .putData("referenceId", String.valueOf(event.getReferenceId()))
                .putData("senderId", String.valueOf(event.getSenderId()))
                .build();

        try {
            String response = FirebaseMessaging.getInstance().send(message);
            log.info("FCM sent: userId={}, response={}", event.getReceiverId(), response);
        } catch (FirebaseMessagingException e) {
            log.error("FCM send failed: userId={}", event.getReceiverId(), e);
        }
    }
}
