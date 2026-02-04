package com.mandarin.backend.indoor.dto.response;

import com.mandarin.backend.indoor.dto.common.IndoorDestination;
import com.mandarin.backend.indoor.dto.common.IndoorPoint;
import com.mandarin.backend.indoor.dto.common.IndoorTurn;
import com.mandarin.backend.indoor.dto.common.IndoorWaypoint;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;

import java.util.List;

@Getter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class IndoorRouteResponse {

    private String routeId;
    private Long mapId;

    private IndoorPoint start;
    private IndoorDestination destination;

    private Double distanceMeters;

    @Builder.Default
    private List<IndoorPoint> polyline = List.of();

    @Builder.Default
    private List<IndoorWaypoint> waypoints = List.of();

    @Builder.Default
    private List<IndoorTurn> turns = List.of();
}
