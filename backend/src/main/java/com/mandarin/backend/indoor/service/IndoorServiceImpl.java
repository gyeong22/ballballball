package com.mandarin.backend.indoor.service;

import com.mandarin.backend.indoor.dto.common.IndoorLandmarkItem;
import com.mandarin.backend.indoor.dto.common.IndoorLandmarkType;
import com.mandarin.backend.indoor.dto.request.IndoorLandmarksRequest;
import com.mandarin.backend.indoor.dto.request.IndoorLocalizeRequest;
import com.mandarin.backend.indoor.dto.request.IndoorRouteRequest;
import com.mandarin.backend.indoor.dto.response.*;
import com.mandarin.backend.indoor.entity.IndoorLandmark;
import com.mandarin.backend.indoor.entity.IndoorPoi;
import com.mandarin.backend.indoor.repository.*;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;


import java.util.List;

@Slf4j
@Service
public class IndoorServiceImpl implements IndoorService {
    private final IndoorMapRepository indoorMapRepository;
    private final IndoorPoiRepository indoorPoiRepository;
    private final IndoorLandmarkRepository indoorLandmarkRepository;
    private final IndoorNodeRepository indoorNodeRepository;
    private final IndoorEdgeRepository indoorEdgeRepository;
    private final ObjectMapper objectMapper;

    public IndoorServiceImpl(
            IndoorMapRepository indoorMapRepository,
            IndoorPoiRepository indoorPoiRepository,
            IndoorLandmarkRepository indoorLandmarkRepository,
            IndoorNodeRepository indoorNodeRepository,
            IndoorEdgeRepository indoorEdgeRepository,
            ObjectMapper objectMapper
    ) {
        this.indoorMapRepository = indoorMapRepository;
        this.indoorPoiRepository = indoorPoiRepository;
        this.indoorLandmarkRepository = indoorLandmarkRepository;
        this.indoorNodeRepository = indoorNodeRepository;
        this.indoorEdgeRepository = indoorEdgeRepository;
        this.objectMapper = objectMapper;
    }

    @Transactional(readOnly = true)
    @Override
    public IndoorPoisResponse getPois(Long mapId, String category) {
        // 1) map 존재 여부 확인
        if(!indoorMapRepository.existsByMapId(mapId)) {
            throw new IllegalArgumentException("존재하지 않는 map입니다.");
        }

        // 2) 조회하기
        List<IndoorPoi> pois;
        // 2-1) category X
        if(category == null || category.isBlank()) {
            pois = indoorPoiRepository.findByMapId(mapId);
        } else { // 2-2) category 존재
            pois = indoorPoiRepository.findByMapIdAndCategory(mapId, category);
        }

        // 3) dto mapping
        List<PoiItem> items = pois.stream()
                .map(p -> PoiItem.builder()
                        .poiId(p.getPoiId())
                        .name(p.getName())
                        .category(p.getCategory())
                        .x(p.getX())
                        .y(p.getY())
                        .build()
                )
                .toList();

        return IndoorPoisResponse.builder()
                .mapId(mapId)
                .pois(items)
                .build();
    }

    @Override
    public IndoorLandmarksResponse getLandmarks(Long mapId, IndoorLandmarksRequest request) {
        // 1) map 존재 여부 확인
        if(!indoorMapRepository.existsByMapId(mapId)) {
            throw new IllegalArgumentException("존재하지 않는 map입니다.");
        }

        // 2) req 정규화
        IndoorLandmarkType type = request.getType() != null ? request.getType() : IndoorLandmarkType.ALL;

        String q = request.getQ();
        if (q != null && q.isBlank()) q = null;

        int limit = request.getLimit() != null ? request.getLimit() : 200;
        int offset = request.getOffset() != null ? request.getOffset() : 0;

        // 3) landmark 조회
        boolean includeOcr = (type == IndoorLandmarkType.ALL || type == IndoorLandmarkType.OCR);
        boolean includeImage = (type == IndoorLandmarkType.ALL || type == IndoorLandmarkType.IMAGE);

        // 둘 다 false일 경우
        if (!includeOcr && !includeImage) {
            return IndoorLandmarksResponse.builder()
                    .mapId(mapId)
                    .landmarks(List.of())
                    .build();
        }

        List<IndoorLandmark> landmarks = indoorLandmarkRepository.findLandmarksNative(
                mapId, includeImage, includeOcr, q, limit, offset
        );

        // 4) dto mapping
        List<IndoorLandmarkItem> items = landmarks.stream()
                .map(i -> IndoorLandmarkItem.builder()
                        .landmarkId(i.getLandmarkId())
                        .canonicalText(i.getCanonicalText())
                        .aliases(parseAliases(i.getAliases()))
                        .imageKey(i.getImageKey())
                        .x(i.getX())
                        .y(i.getY())
                        .yawDeg(i.getYawDeg())
                        .priority(i.getPriority())
                        .build()
                ).toList();

        return IndoorLandmarksResponse.builder()
                .build();
    }

    @Override
    public IndoorLocalizeResponse localize(IndoorLocalizeRequest request) {

        return null;
    }

    @Override
    public IndoorRouteResponse createRoute(IndoorRouteRequest request) {

        return null;
    }

    private List<String> parseAliases(String json) {
        if (json == null || json.isBlank()) return List.of();
        try {
            return objectMapper.readValue(json, new TypeReference<List<String>>() {});
        } catch (Exception e) {
            return List.of();
        }
    }

}
