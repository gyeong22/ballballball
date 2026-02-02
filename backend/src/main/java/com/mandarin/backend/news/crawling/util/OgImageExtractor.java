package com.mandarin.backend.news.crawling.util;

import org.jsoup.Jsoup;
import org.jsoup.nodes.Document;
import org.springframework.stereotype.Component;

@Component
public class OgImageExtractor {
    public String extract(String articleUrl) {
        try {
            Document doc = Jsoup.connect(articleUrl)
                    .userAgent("Mozilla/5.0")
                    .timeout(5000)
                    .get();

            var meta = doc.selectFirst("meta[property=og:image]");
            if (meta == null) return null;

            String img = meta.attr("content");
            return (img == null || img.isBlank()) ? null : img.trim();
        } catch (Exception e) {
            return null;
        }
    }
}
