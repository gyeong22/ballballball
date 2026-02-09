package com.mandarin.backend.indoor.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.indoor.dto.request.IndoorLandmarksRequest;
import com.mandarin.backend.indoor.dto.request.IndoorLocalizeRequest;
import com.mandarin.backend.indoor.dto.request.IndoorRouteRequest;
import com.mandarin.backend.indoor.dto.response.IndoorLandmarksResponse;
import com.mandarin.backend.indoor.dto.response.IndoorLocalizeResponse;
import com.mandarin.backend.indoor.dto.response.IndoorPoisResponse;
import com.mandarin.backend.indoor.dto.response.IndoorRouteResponse;
import com.mandarin.backend.indoor.service.IndoorService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@Slf4j
@RequestMapping("/api/v1/indoor")
public class IndoorController {

    private final IndoorService indoorService;

    public IndoorController(IndoorService indoorService) {
        this.indoorService = indoorService;
    }

    @GetMapping("/maps/{mapId}/pois")
    public ResponseEntity<ApiResponse<IndoorPoisResponse>> getPois(
            @PathVariable Long mapId,
            @RequestParam(required = false) String category
    ) {

        IndoorPoisResponse res = indoorService.getPois(mapId, category);

        return ResponseEntity.ok(ApiResponse.success(res));
    }

    @GetMapping("/maps/{mapId}/landmarks")
    public ResponseEntity<ApiResponse<IndoorLandmarksResponse>> getLandmarks(
            @PathVariable Long mapId,
            @ModelAttribute IndoorLandmarksRequest request
            ) {
        IndoorLandmarksResponse res = indoorService.getLandmarks(mapId, request);

        return ResponseEntity.ok(ApiResponse.success(res));
    }

    @PostMapping("/localize")
    public ResponseEntity<ApiResponse<?>> localize(@RequestBody IndoorLocalizeRequest request) {
        IndoorLocalizeResponse res = indoorService.localize(request);
        return ResponseEntity.ok(ApiResponse.success(res));
    }

    @PostMapping("/routes")
    public ResponseEntity<ApiResponse<?>> createRoute(
            @RequestBody IndoorRouteRequest request
    ) {
        IndoorRouteResponse res = indoorService.createRoute(request);
        log.info("==============================================see wayPoint=========================" + res.getWaypoints());
        return ResponseEntity.ok(ApiResponse.success(res));
    }
}
