package com.mandarin.backend.common.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;
import org.springframework.transaction.annotation.EnableTransactionManagement;

@Configuration
@EnableJpaAuditing // 생성일시, 수정일시 자동화
@EnableTransactionManagement
public class JpaConfig {
}
