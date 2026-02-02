package com.mandarin.backend.user.repository;

import com.mandarin.backend.user.dto.UserResponse;
import com.mandarin.backend.user.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    boolean existsByNickname(String nickname);
    Optional<User> findById(Long userId);
    boolean existsByNicknameAndUserIdNot(String nickname, Long userId);

    Optional<User> findByNickname(String botNickname);
}
