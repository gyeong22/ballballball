package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.PostMedia;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface PostMediaRepository extends JpaRepository<PostMedia, Long> {
    List<PostMedia> findByPostId(Long postId);
    void deleteByPostId(Long postId);

    List<PostMedia> findByPostIdOrderByIdAsc(Long postId);
    List<PostMedia> findByPostIdInOrderByPostIdAscIdAsc(List<Long> postIds);

}