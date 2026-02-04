package com.mandarin.backend.indoor.service;

import com.mandarin.backend.indoor.dto.common.IndoorDestination;
import com.mandarin.backend.indoor.dto.common.IndoorLandmarkItem;
import com.mandarin.backend.indoor.dto.common.IndoorLandmarkType;
import com.mandarin.backend.indoor.dto.common.IndoorPoint;
import com.mandarin.backend.indoor.dto.common.IndoorRouteOptions;
import com.mandarin.backend.indoor.dto.common.IndoorTurn;
import com.mandarin.backend.indoor.dto.common.IndoorTurnType;
import com.mandarin.backend.indoor.dto.common.IndoorWaypoint;
import com.mandarin.backend.indoor.dto.common.IndoorWaypointKind;
import com.mandarin.backend.indoor.dto.request.IndoorLandmarksRequest;
import com.mandarin.backend.indoor.dto.request.IndoorLocalizeRequest;
import com.mandarin.backend.indoor.dto.request.IndoorRouteRequest;
import com.mandarin.backend.indoor.dto.response.*;
import com.mandarin.backend.indoor.entity.IndoorLandmark;
import com.mandarin.backend.indoor.entity.IndoorEdge;
import com.mandarin.backend.indoor.entity.IndoorMap;
import com.mandarin.backend.indoor.entity.IndoorNode;
import com.mandarin.backend.indoor.entity.IndoorPoi;
import com.mandarin.backend.indoor.repository.*;
import jakarta.validation.constraints.NotNull;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;


import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.PriorityQueue;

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
                .mapId(mapId)
                .landmarks(items)
                .build();
    }

    @Override
    public IndoorLocalizeResponse localize(IndoorLocalizeRequest request) {

        return null;
    }

    @Transactional(readOnly = true)
    @Override
    public IndoorRouteResponse createRoute(IndoorRouteRequest request) {
        // 1) map 존재 여부 확인
        IndoorMap map = indoorMapRepository.findById(request.getMapId())
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 map입니다."));

        // 2) 좌표 검증, bounds 체크
        // (start.x, start.y)
        IndoorPoint start = request.getStart();
        validateStart(start, map);

        // destination
        IndoorPoi destination =  indoorPoiRepository.findById(request.getDestinationPoiId())
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 목적지입니다."));

        // 3) 출발점에서 가장 가까운 노드 찾기
        IndoorNode startNode = findNearestNode(map.getMapId(), start);

        // 4) 최단 경로 찾기
        List<IndoorNode> nodePath = findShortestPath(
                request.getMapId(),
                startNode.getNodeId(),
                destination.getNearestNodeId()
        );

        if(nodePath == null || nodePath.isEmpty()) {
            throw new IllegalArgumentException("경로가 존재하지 않습니다.");
        }

        // 5) 노드 경로 -> polyline
        List<IndoorPoint> polyline = buildPolyline(start, nodePath, destination);

        // 6) polyline -> waypoints
        IndoorRouteOptions options = request.getOptions() != null ? request.getOptions() : new IndoorRouteOptions();
        double spacing = options.getWaypointSpacingMeters() != null ? options.getWaypointSpacingMeters() : 1.5;
        double turnThreshold = options.getTurnAngleThresholdDeg() != null ? options.getTurnAngleThresholdDeg() : 35.0;

        List<IndoorWaypoint> waypoints = buildWaypoints(polyline, spacing);
        List<IndoorTurn> turns = buildTurns(polyline, waypoints, turnThreshold);

        double distanceMeters = calcPolylineDistance(polyline);

        IndoorDestination destDto = IndoorDestination.builder()
                .poiId(destination.getPoiId())
                .name(destination.getName())
                .x(destination.getX())
                .y(destination.getY())
                .build();

        return IndoorRouteResponse.builder()
                .routeId("rt_" + System.currentTimeMillis())
                .mapId(map.getMapId())
                .start(start)
                .destination(destDto)
                .distanceMeters(distanceMeters)
                .polyline(polyline)
                .waypoints(waypoints)
                .turns(turns)
                .build();
    }

    private List<IndoorPoint> buildPolyline(IndoorPoint start, List<IndoorNode> nodePath, IndoorPoi destination) {
        List<IndoorPoint> polyline = new ArrayList<>();
        polyline.add(start);

        for( IndoorNode n : nodePath ){
            polyline.add(new IndoorPoint(n.getX(), n.getY()));
        }

        polyline.add(new IndoorPoint(destination.getX(), destination.getY()));

        return polyline;
    }

    private List<IndoorNode> findShortestPath(@NotNull Long mapId, Long nodeId, Long nearestNodeId) {
        if (nodeId == null || nearestNodeId == null) {
            return List.of();
        }

        List<IndoorNode> nodes = indoorNodeRepository.findByMapId(mapId);

        Map<Long, IndoorNode> nodeMap = new HashMap<>();
        for (IndoorNode n : nodes) {
            nodeMap.put(n.getNodeId(), n);
        }

        if (!nodeMap.containsKey(nodeId) || !nodeMap.containsKey(nearestNodeId)) {
            return List.of();
        }

        List<IndoorEdge> edges = indoorEdgeRepository.findByMapId(mapId);

        Map<Long, List<EdgeRef>> graph = new HashMap<>();
        for (IndoorEdge e : edges) {
            addEdge(graph, e.getFromNodeId(), e.getToNodeId(), e.getWeightMeters(), nodeMap);
            if (e.isBidirectional()) {
                addEdge(graph, e.getToNodeId(), e.getFromNodeId(), e.getWeightMeters(), nodeMap);
            }
        }

        // A* 탐색
        Map<Long, Double> gScore = new HashMap<>();
        Map<Long, Long> prev = new HashMap<>();
        PriorityQueue<NodeDist> open = new PriorityQueue<>(Comparator.comparingDouble(a -> a.dist));

        gScore.put(nodeId, 0.0);
        open.add(new NodeDist(nodeId, heuristic(nodeMap.get(nodeId), nodeMap.get(nearestNodeId))));

        while (!open.isEmpty()) {
            NodeDist cur = open.poll();
            Long curId = cur.nodeId;
            if (curId.equals(nearestNodeId)) {
                break;
            }

            double curG = gScore.getOrDefault(curId, Double.POSITIVE_INFINITY);
            for (EdgeRef ref : graph.getOrDefault(curId, List.of())) {
                double tentativeG = curG + ref.weight;
                if (tentativeG < gScore.getOrDefault(ref.toNodeId, Double.POSITIVE_INFINITY)) {
                    gScore.put(ref.toNodeId, tentativeG);
                    prev.put(ref.toNodeId, curId);
                    double f = tentativeG + heuristic(nodeMap.get(ref.toNodeId), nodeMap.get(nearestNodeId));
                    open.add(new NodeDist(ref.toNodeId, f));
                }
            }
        }

        if (!gScore.containsKey(nearestNodeId)) {
            return List.of();
        }

        List<IndoorNode> path = new ArrayList<>();
        Long cur = nearestNodeId;
        while (cur != null) {
            IndoorNode n = nodeMap.get(cur);
            if (n == null) break;
            path.add(0, n);
            if (cur.equals(nodeId)) break;
            cur = prev.get(cur);
        }
        return path;
    }

    private IndoorNode findNearestNode(Long mapId, IndoorPoint start) {
        return indoorNodeRepository.findByMapId(mapId).stream()
                .min(Comparator.comparingDouble(n -> dist(start.getX(), start.getY(), n.getX(), n.getY())))
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 노드입니다."));
    }

    private void validateStart(IndoorPoint start, IndoorMap map) {
        if (start == null || start.getX() == null || start.getY() == null) {
            throw new IllegalArgumentException("유효하지 않은 start 좌표입니다.");
        }
        if (start.getX() < map.getMinX() || start.getX() > map.getMaxX()
                || start.getY() < map.getMinY() || start.getY() > map.getMaxY()) {
            throw new IllegalArgumentException("start 좌표가 지도 bounds 밖입니다.");
        }
    }

    private List<String> parseAliases(String json) {
        if (json == null || json.isBlank()) return List.of();
        try {
            return objectMapper.readValue(json, new TypeReference<List<String>>() {});
        } catch (Exception e) {
            return List.of();
        }
    }

    private List<IndoorWaypoint> buildWaypoints(List<IndoorPoint> polyline, double spacingMeters) {
        if (polyline == null || polyline.isEmpty()) {
            return List.of();
        }
        double spacing = spacingMeters > 0 ? spacingMeters : 1.5;

        List<IndoorWaypoint> waypoints = new ArrayList<>();
        IndoorPoint first = polyline.get(0);
        waypoints.add(new IndoorWaypoint(0, first.getX(), first.getY(), IndoorWaypointKind.START));

        int idx = 1;
        double carry = 0.0;

        for (int i = 0; i < polyline.size() - 1; i++) {
            IndoorPoint a = polyline.get(i);
            IndoorPoint b = polyline.get(i + 1);
            double segLen = dist(a.getX(), a.getY(), b.getX(), b.getY());
            if (segLen <= 0.0) {
                continue;
            }
            double distFromA = spacing - carry;
            while (distFromA < segLen) {
                double t = distFromA / segLen;
                double x = a.getX() + t * (b.getX() - a.getX());
                double y = a.getY() + t * (b.getY() - a.getY());
                waypoints.add(new IndoorWaypoint(idx++, x, y, IndoorWaypointKind.PATH));
                distFromA += spacing;
            }
            carry = segLen - (distFromA - spacing);
        }

        IndoorPoint last = polyline.get(polyline.size() - 1);
        IndoorWaypoint tail = waypoints.get(waypoints.size() - 1);
        if (samePoint(tail.getX(), tail.getY(), last.getX(), last.getY())) {
            waypoints.set(waypoints.size() - 1,
                    new IndoorWaypoint(tail.getIdx(), tail.getX(), tail.getY(), IndoorWaypointKind.DEST));
        } else {
            waypoints.add(new IndoorWaypoint(idx, last.getX(), last.getY(), IndoorWaypointKind.DEST));
        }

        return waypoints;
    }

    private List<IndoorTurn> buildTurns(List<IndoorPoint> polyline, List<IndoorWaypoint> waypoints, double thresholdDeg) {
        if (polyline == null || polyline.size() < 3) {
            return List.of();
        }
        double threshold = thresholdDeg > 0 ? thresholdDeg : 35.0;
        List<IndoorTurn> turns = new ArrayList<>();

        for (int i = 1; i < polyline.size() - 1; i++) {
            IndoorPoint prev = polyline.get(i - 1);
            IndoorPoint cur = polyline.get(i);
            IndoorPoint next = polyline.get(i + 1);

            double dx1 = cur.getX() - prev.getX();
            double dy1 = cur.getY() - prev.getY();
            double dx2 = next.getX() - cur.getX();
            double dy2 = next.getY() - cur.getY();

            double len1 = Math.hypot(dx1, dy1);
            double len2 = Math.hypot(dx2, dy2);
            if (len1 == 0.0 || len2 == 0.0) {
                continue;
            }

            double cos = (dx1 * dx2 + dy1 * dy2) / (len1 * len2);
            cos = Math.max(-1.0, Math.min(1.0, cos));
            double angle = Math.toDegrees(Math.acos(cos));
            if (angle < threshold) {
                continue;
            }

            double cross = dx1 * dy2 - dy1 * dx2;
            IndoorTurnType type = cross > 0 ? IndoorTurnType.LEFT : (cross < 0 ? IndoorTurnType.RIGHT : IndoorTurnType.STRAIGHT);

            int waypointIdx = findNearestWaypointIndex(waypoints, cur);
            if (waypointIdx >= 0) {
                IndoorWaypoint wp = waypoints.get(waypointIdx);
                if (wp.getKind() == IndoorWaypointKind.PATH) {
                    waypoints.set(waypointIdx,
                            new IndoorWaypoint(wp.getIdx(), wp.getX(), wp.getY(), IndoorWaypointKind.TURN));
                }
                turns.add(new IndoorTurn(wp.getIdx(), type, angle));
            }
        }

        return turns;
    }

    private int findNearestWaypointIndex(List<IndoorWaypoint> waypoints, IndoorPoint target) {
        double best = Double.POSITIVE_INFINITY;
        int bestIdx = -1;
        for (int i = 0; i < waypoints.size(); i++) {
            IndoorWaypoint w = waypoints.get(i);
            double d = dist(w.getX(), w.getY(), target.getX(), target.getY());
            if (d < best) {
                best = d;
                bestIdx = i;
            }
        }
        return bestIdx;
    }

    private double calcPolylineDistance(List<IndoorPoint> polyline) {
        if (polyline == null || polyline.size() < 2) return 0.0;
        double sum = 0.0;
        for (int i = 0; i < polyline.size() - 1; i++) {
            IndoorPoint a = polyline.get(i);
            IndoorPoint b = polyline.get(i + 1);
            sum += dist(a.getX(), a.getY(), b.getX(), b.getY());
        }
        return sum;
    }

    private double dist(Double x1, Double y1, Double x2, Double y2) {
        if (x1 == null || y1 == null || x2 == null || y2 == null) return Double.POSITIVE_INFINITY;
        return Math.hypot(x1 - x2, y1 - y2);
    }

    private boolean samePoint(Double x1, Double y1, Double x2, Double y2) {
        if (x1 == null || y1 == null || x2 == null || y2 == null) return false;
        double eps = 1e-6;
        return Math.abs(x1 - x2) < eps && Math.abs(y1 - y2) < eps;
    }

    private double heuristic(IndoorNode a, IndoorNode b) {
        if (a == null || b == null) return 0.0;
        return dist(a.getX(), a.getY(), b.getX(), b.getY());
    }

    private void addEdge(Map<Long, List<EdgeRef>> graph, Long from, Long to, Double weightMeters, Map<Long, IndoorNode> nodeMap) {
        IndoorNode a = nodeMap.get(from);
        IndoorNode b = nodeMap.get(to);
        if (a == null || b == null) return;
        double w = weightMeters != null ? weightMeters : dist(a.getX(), a.getY(), b.getX(), b.getY());
        graph.computeIfAbsent(from, k -> new ArrayList<>()).add(new EdgeRef(to, w));
    }

    private static class EdgeRef {
        private final Long toNodeId;
        private final double weight;

        private EdgeRef(Long toNodeId, double weight) {
            this.toNodeId = toNodeId;
            this.weight = weight;
        }
    }

    private static class NodeDist {
        private final Long nodeId;
        private final double dist;

        private NodeDist(Long nodeId, double dist) {
            this.nodeId = nodeId;
            this.dist = dist;
        }
    }
}
