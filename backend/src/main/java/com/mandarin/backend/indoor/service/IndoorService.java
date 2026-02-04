package com.mandarin.backend.indoor.service;

import com.mandarin.backend.indoor.dto.request.IndoorLandmarksRequest;
import com.mandarin.backend.indoor.dto.request.IndoorLocalizeRequest;
import com.mandarin.backend.indoor.dto.request.IndoorRouteRequest;
import com.mandarin.backend.indoor.dto.response.IndoorLandmarksResponse;
import com.mandarin.backend.indoor.dto.response.IndoorLocalizeResponse;
import com.mandarin.backend.indoor.dto.response.IndoorPoisResponse;
import com.mandarin.backend.indoor.dto.response.IndoorRouteResponse;

public interface IndoorService {
    IndoorPoisResponse getPois(Long mapId, String category);

    IndoorLandmarksResponse getLandmarks(Long mapId, IndoorLandmarksRequest request);

    IndoorLocalizeResponse localize(IndoorLocalizeRequest request);

    IndoorRouteResponse createRoute(IndoorRouteRequest request);
}
