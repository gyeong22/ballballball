package com.mandarin.backend.user.repository;

import com.mandarin.backend.user.entity.SocialLogin;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface SocialLoginRepository extends JpaRepository<SocialLogin, Long> {
    Optional<SocialLogin> findByProviderAndProviderUserId(String provider, String providerUserId);
}
