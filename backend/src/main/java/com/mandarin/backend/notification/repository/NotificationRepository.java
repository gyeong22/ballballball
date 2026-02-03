package com.mandarin.backend.notification.repository;

import com.mandarin.backend.notification.entity.Notification;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface NotificationRepository extends JpaRepository<Notification, Long> {

    @Query(value = """
            SELECT * FROM notification
            WHERE receiver_id = :receiverId
            ORDER BY id DESC
            LIMIT :size
            """, nativeQuery = true)
    List<Notification> findByReceiverIdWithLimit(@Param("receiverId") Long receiverId,
                                                 @Param("size") int size);

    @Query(value = """
            SELECT * FROM notification
            WHERE receiver_id = :receiverId AND id < :cursor
            ORDER BY id DESC
            LIMIT :size
            """, nativeQuery = true)
    List<Notification> findByReceiverIdWithCursor(@Param("receiverId") Long receiverId,
                                                  @Param("cursor") Long cursor,
                                                  @Param("size") int size);

    long countByReceiverIdAndIsReadFalse(Long receiverId);

    @Modifying
    @Query("UPDATE Notification n SET n.isRead = true WHERE n.receiverId = :receiverId AND n.isRead = false")
    int markAllAsReadByReceiverId(@Param("receiverId") Long receiverId);
}
