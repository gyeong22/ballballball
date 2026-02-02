package com.mandarin.backend.news.repository;

import com.mandarin.backend.news.entity.News;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.transaction.annotation.Transactional;

import java.time.OffsetDateTime;
import java.util.List;

public interface NewsRepository extends JpaRepository<News, Long> {

    @Modifying
    @Transactional
    @Query(value = """
        INSERT INTO news (
            url, title, summary, content, image_url, published_at, fetched_at, updated_at
        )
        VALUES (
            :url, :title, :summary, :content, :imageUrl, :publishedAt, now(), now()
        )
        ON CONFLICT (url)
        DO UPDATE SET
            title = EXCLUDED.title,
            summary = EXCLUDED.summary,
            content = COALESCE(EXCLUDED.content, news.content),
            image_url = COALESCE(EXCLUDED.image_url, news.image_url),
            published_at = COALESCE(EXCLUDED.published_at, news.published_at),
            updated_at = now()
        """, nativeQuery = true)
    void upsert(
            @Param("url") String url,
            @Param("title") String title,
            @Param("summary") String summary,
            @Param("content") String content,
            @Param("imageUrl") String imageUrl,
            @Param("publishedAt") OffsetDateTime publishedAt
    );
}
