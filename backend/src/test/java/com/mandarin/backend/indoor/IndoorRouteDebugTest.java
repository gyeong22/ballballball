package com.mandarin.backend.indoor;

import com.mandarin.backend.indoor.dto.common.IndoorPoint;
import com.mandarin.backend.indoor.dto.request.IndoorRouteRequest;
import com.mandarin.backend.indoor.dto.response.IndoorRouteResponse;
import com.mandarin.backend.indoor.service.IndoorService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;

@SpringBootTest
@ActiveProfiles("dev")
class IndoorRouteDebugTest {

    @Autowired
    private IndoorService indoorService;

    @Test
    void route_221_to_213() {
        // 221호 -> 213호 (mapId=1 기준)
        IndoorRouteRequest req = IndoorRouteRequest.builder()
                        .mapId(1L)
                        .start(new IndoorPoint(14.63, 4.17)) // 221호 좌표
                .destinationPoiId(3L) // 213호 poiId
                .build();

        IndoorRouteResponse res = indoorService.createRoute(req);

        System.out.println("routeId=" + res.getRouteId());
        System.out.println("distanceMeters=" + res.getDistanceMeters());
        res.getTurns().forEach(t -> System.out.println("turnType=" + t.getType()));
        System.out.println("waypoints.size=" + res.getWaypoints().size());
        System.out.println("polyline.size=" + res.getPolyline().size());
    }
}
