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

        // 출발 yaw 계산 (map 기준)
        var poly = res.getPolyline();
        if (poly.size() >= 2) {
            var a = poly.get(0);
            var b = poly.get(1);
            double dx = b.getX() - a.getX();
            double dy = b.getY() - a.getY();
            double yawRad = Math.atan2(dx, -dy); // map (x,y) -> AR (x,z) 기준
            double yawDeg = Math.toDegrees(yawRad);
            System.out.println("startYawDeg=" + yawDeg);
        }


        System.out.println("routeId=" + res.getRouteId());
        System.out.println("distanceMeters=" + res.getDistanceMeters());
        res.getTurns().forEach(t -> System.out.println("turnType=" + t.getType()));
        System.out.println("waypoints.size=" + res.getWaypoints().size());
        System.out.println("polyline.size=" + res.getPolyline().size());
    }
}
