package com.mandarin.backend.indoor.service;

import com.mandarin.backend.indoor.dto.request.IndoorLandmarksRequest;
import com.mandarin.backend.indoor.dto.request.IndoorLocalizeRequest;
import com.mandarin.backend.indoor.dto.request.IndoorRouteRequest;
import com.mandarin.backend.indoor.dto.response.*;
import com.mandarin.backend.indoor.entity.IndoorPoi;
import com.mandarin.backend.indoor.repository.*;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Slf4j
@Service
public class IndoorServiceImpl implements IndoorService {
    private final IndoorMapRepository indoorMapRepository;
    private final IndoorPoiRepository indoorPoiRepository;
    private final IndoorLandmarkRepository indoorLandmarkRepository;
    private final IndoorNodeRepository indoorNodeRepository;
    private final IndoorEdgeRepository indoorEdgeRepository;

    public IndoorServiceImpl(
            IndoorMapRepository indoorMapRepository,
            IndoorPoiRepository indoorPoiRepository,
            IndoorLandmarkRepository indoorLandmarkRepository,
            IndoorNodeRepository indoorNodeRepository,
            IndoorEdgeRepository indoorEdgeRepository
    ) {
        this.indoorMapRepository = indoorMapRepository;
        this.indoorPoiRepository = indoorPoiRepository;
        this.indoorLandmarkRepository = indoorLandmarkRepository;
        this.indoorNodeRepository = indoorNodeRepository;
        this.indoorEdgeRepository = indoorEdgeRepository;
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

        return null;
    }

    @Override
    public IndoorLocalizeResponse localize(IndoorLocalizeRequest request) {

        return null;
    }

    @Override
    public IndoorRouteResponse createRoute(IndoorRouteRequest request) {

        return null;
    }
}
