package com.mandarin.backend.notification.config;

import org.apache.kafka.clients.admin.NewTopic;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.kafka.config.TopicBuilder;

@Configuration
public class KafkaConfig {

    public static final String NOTIFICATION_TOPIC = "notification-topic";
    public static final String EMBEDDING_TOPIC = "embedding-topic";

    @Bean
    public NewTopic notificationTopic() {
        return TopicBuilder.name(NOTIFICATION_TOPIC)
                .partitions(3)
                .replicas(1)
                .build();
    }

    @Bean
    public NewTopic embeddingTopic() {
        return TopicBuilder.name(EMBEDDING_TOPIC)
                .partitions(3)
                .replicas(1)
                .build();
    }
}
