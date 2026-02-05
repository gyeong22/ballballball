package com.mandarin.backend.indoor.service;

import com.mandarin.backend.indoor.dto.common.IndoorDestination;
import com.mandarin.backend.indoor.dto.common.IndoorLandmarkItem;
import com.mandarin.backend.indoor.dto.common.IndoorLandmarkType;
import com.mandarin.backend.indoor.dto.common.IndoorLocalizeBest;
import com.mandarin.backend.indoor.dto.common.IndoorLocalizeCandidate;
import com.mandarin.backend.indoor.dto.common.IndoorLocalizeReason;
import com.mandarin.backend.indoor.dto.common.IndoorLocalizeStatus;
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
import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import jakarta.validation.constraints.NotNull;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;


import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.PriorityQueue;
import java.util.Set;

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
    @Transactional(readOnly = true)
    @Override
    public IndoorLocalizeResponse localize(IndoorLocalizeRequest request) {
        log.info("[IndoorLocalize] mapId={}, ocrResult={}", request.getMapId(), request.getOcrResult());

        IndoorMap map = indoorMapRepository.findById(request.getMapId())
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 map입니다."));

        // 1) OCR 텍스트 추출
        List<OcrLine> ocrLines = getOcrLines(request);
        double confThreshold = 0.6;
        List<OcrLine> filteredLines = ocrLines.stream()
                .filter(l -> l.text != null && !l.text.isBlank())
                .filter(l -> l.confidence == null || l.confidence >= confThreshold)
                .toList();

        if (filteredLines.isEmpty()) {
            return IndoorLocalizeResponse.builder()
                    .status(IndoorLocalizeStatus.FAIL)
                    .reason(IndoorLocalizeReason.NO_MATCH)
                    .build();
        }

        // 2) 각 OCR 줄마다 원본으로 DB 검색
        List<CandidateScore> allCandidates = new ArrayList<>();

        for (OcrLine line : filteredLines) {
            // ✅ 기본 전처리만 (trim만)
            String queryText = line.text.trim();
            if (queryText.isBlank()) {
                continue;
            }

            // DB에서 유사도 계산 (원본 기준)
            List<IndoorLandmarkSimilarityRepository> views =
                    indoorLandmarkRepository.findLandmarksBySimilarity(
                            request.getMapId(), queryText, 1000
                    );

            // 패턴 보너스는 정규화 버전으로 계산
            String normalized = normalizeText(queryText);
            double bonus = calculatePatternBonus(normalized);

            // OCR confidence 가중치
            double confWeight = line.confidence == null ? 1.0 : (0.5 + 0.5 * line.confidence);

            for (IndoorLandmarkSimilarityRepository v : views) {
                double dbSimilarity = v.getSimilarity() == null ? 0.0 : v.getSimilarity();
                double finalScore = dbSimilarity * confWeight + bonus;
                allCandidates.add(new CandidateScore(toIndoorLandmark(v), finalScore));
            }
        }

        if (allCandidates.isEmpty()) {
            return IndoorLocalizeResponse.builder()
                    .status(IndoorLocalizeStatus.FAIL)
                    .reason(IndoorLocalizeReason.NO_MATCH)
                    .build();
        }

        // 3) 힌트 필터링
        boolean usedHint = request.getHint() != null
                && request.getHint().getX() != null
                && request.getHint().getY() != null;

        if (usedHint) {
            double hx = request.getHint().getX();
            double hy = request.getHint().getY();
            double hintRadius = request.getHint().getRadiusMeters() != null
                    ? request.getHint().getRadiusMeters() : 25.0;

            int beforeHint = allCandidates.size();
            allCandidates = allCandidates.stream()
                    .filter(c -> dist(c.landmark.getX(), c.landmark.getY(), hx, hy) <= hintRadius)
                    .toList();

            if (beforeHint > 0 && allCandidates.isEmpty()) {
                return IndoorLocalizeResponse.builder()
                        .status(IndoorLocalizeStatus.FAIL)
                        .reason(IndoorLocalizeReason.OUT_OF_HINT_RADIUS)
                        .build();
            }
        }

        // 4) 점수 정렬 및 중복 제거
        Map<Long, CandidateScore> bestByLandmark = new HashMap<>();
        for (CandidateScore c : allCandidates) {
            Long lmId = c.landmark.getLandmarkId();
            if (!bestByLandmark.containsKey(lmId) || c.score > bestByLandmark.get(lmId).score) {
                bestByLandmark.put(lmId, c);
            }
        }

        List<CandidateScore> uniqueCandidates = new ArrayList<>(bestByLandmark.values());
        uniqueCandidates.sort((a, b) -> Double.compare(b.score, a.score));

        // 5) 상위 후보 선택
        int maxCandidates = request.getMaxCandidates() != null
                ? request.getMaxCandidates() : 3;
        List<CandidateScore> top = uniqueCandidates.stream()
                .limit(maxCandidates)
                .toList();

        if (top.isEmpty()) {
            return IndoorLocalizeResponse.builder()
                    .status(IndoorLocalizeStatus.FAIL)
                    .reason(IndoorLocalizeReason.NO_MATCH)
                    .build();
        }

        // 6) threshold 적용
        double successThreshold = 0.3;
        double ambiguousDelta = 0.1;

        CandidateScore best = top.get(0);
        if (best.score < successThreshold) {
            return IndoorLocalizeResponse.builder()
                    .status(IndoorLocalizeStatus.FAIL)
                    .reason(IndoorLocalizeReason.LOW_CONFIDENCE)
                    .build();
        }

        // 7) ambiguous 판단
        boolean ambiguous = top.size() > 1
                && (best.score - top.get(1).score) <= ambiguousDelta;

        List<IndoorLocalizeCandidate> candidates = top.stream()
                .map(this::toLocalizeCandidate)
                .toList();

        if (ambiguous) {
            return IndoorLocalizeResponse.builder()
                    .status(IndoorLocalizeStatus.AMBIGUOUS)
                    .candidates(candidates)
                    .reason(IndoorLocalizeReason.MULTIPLE_SIMILAR_MATCHES)
                    .build();
        }

        IndoorLocalizeBest bestDto = toLocalizeBest(best);

        return IndoorLocalizeResponse.builder()
                .status(IndoorLocalizeStatus.SUCCESS)
                .best(bestDto)
                .candidates(candidates)
                .build();
    }

    /**
     * 랜드마크 형태 패턴에 따른 보너스 점수
     * OCR 원본을 정규화한 버전으로 패턴 매칭
     */
    private double calculatePatternBonus(String normalized) {
        if (normalized == null || normalized.isBlank()) {
            return 0.0;
        }

        // ✅ 숫자+HO 패턴 (예: 301HO, 205HO - 정규화 후)
        if (normalized.matches("\\d+HO")) {
            return 0.15;
        }

        // ✅ 게이트 패턴 (예: GATE3, G12)
        if (normalized.matches("(GATE|G)\\d+")) {
            return 0.12;
        }

        // ✅ 순수 숫자 (짧으면서 위치일 가능성)
        if (normalized.matches("\\d{1,4}")) {
            return 0.1;
        }

        // ✅ 알파벳+숫자 조합 (예: A101, B205)
        if (normalized.matches("[A-Z]\\d+")) {
            return 0.1;
        }

        // ✅ 긴 텍스트는 페널티 (안내문일 가능성)
        if (normalized.length() > 15) {
            return -0.05;
        }

        return 0.0;
    }

//    @Transactional(readOnly = true)
//    @Override
//    public IndoorLocalizeResponse localize(IndoorLocalizeRequest request) {
//        log.info("[IndoorLocalize] mapId={}, ocrResult={}", request.getMapId(), request.getOcrResult());
//        // 1) map 존재 여부 확인
//        IndoorMap map = indoorMapRepository.findById(request.getMapId())
//                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 map입니다."));
//
//        // 2) OCR lines 추출 + confidence 필터
//        List<OcrLine> ocrLines = getOcrLines(request);
//        double confThreshold = 0.6;
//        List<OcrLine> filteredLines = ocrLines.stream()
//                .filter(l -> l.text != null && !l.text.isBlank())
//                .filter(l -> l.confidence == null || l.confidence >= confThreshold)
//                .toList();
//
//        if (filteredLines.isEmpty()) {
//            return IndoorLocalizeResponse.builder()
//                    .status(IndoorLocalizeStatus.FAIL)
//                    .reason(IndoorLocalizeReason.NO_MATCH)
//                    .build();
//        }
//
//        // 3) OCR 텍스트 정규화 (여러 변형 생성)
//        String queryText = pickBestOcrText(filteredLines);
//        if (queryText == null || queryText.isBlank()) {
//            return IndoorLocalizeResponse.builder()
//                    .status(IndoorLocalizeStatus.FAIL)
//                    .reason(IndoorLocalizeReason.NO_MATCH)
//                    .build();
//        }
//
//        List<IndoorLandmarkSimilarityRepository> views = indoorLandmarkRepository.findLandmarksBySimilarity(
//                request.getMapId(), queryText, 1000
//        );
//
//        // 4-1) 힌트 필터
//        boolean usedHint = request.getHint() != null
//                && request.getHint().getX() != null
//                && request.getHint().getY() != null;
//        double hintRadius = usedHint
//                ? (request.getHint().getRadiusMeters() != null ? request.getHint().getRadiusMeters() : 25.0)
//                : 0.0;
//
//        int beforeHint = views.size();
//        if (usedHint) {
//            double hx = request.getHint().getX();
//            double hy = request.getHint().getY();
//            double r = hintRadius;
//            views = views.stream()
//                    .filter(v -> dist(v.getX(), v.getY(), hx, hy) <= r)
//                    .toList();
//        }
//
//        if (usedHint && beforeHint > 0 && views.isEmpty()) {
//            return IndoorLocalizeResponse.builder()
//                    .status(IndoorLocalizeStatus.FAIL)
//                    .reason(IndoorLocalizeReason.OUT_OF_HINT_RADIUS)
//                    .build();
//        }
//
//        // 5) 랜드마크별 점수 계산
//        List<CandidateScore> scored = views.stream()
//                .map(v -> new CandidateScore(
//                        toIndoorLandmark(v),
//                        v.getSimilarity() == null ? 0.0 : v.getSimilarity()
//                ))
//                .toList();
//
//        // 6) 최고 점수 선택
//        scored.sort((a, b) -> Double.compare(b.score, a.score));
//
//        int maxCandidates = request.getMaxCandidates() != null ? request.getMaxCandidates() : 3;
//        List<CandidateScore> top = scored.stream().limit(maxCandidates).toList();
//
//        if (top.isEmpty()) {
//            return IndoorLocalizeResponse.builder()
//                    .status(IndoorLocalizeStatus.FAIL)
//                    .reason(IndoorLocalizeReason.NO_MATCH)
//                    .build();
//        }
//
//        // 7) threshold 적용 → matched / unmatched
//        double successThreshold = 0.3;
//        double ambiguousDelta = 0.1;
//
//        CandidateScore best = top.get(0);
//        if (best.score < successThreshold) {
//            return IndoorLocalizeResponse.builder()
//                    .status(IndoorLocalizeStatus.FAIL)
//                    .reason(IndoorLocalizeReason.LOW_CONFIDENCE)
//                    .build();
//        }
//
//        boolean ambiguous = top.size() > 1 && (best.score - top.get(1).score) <= ambiguousDelta;
//
//        List<IndoorLocalizeCandidate> candidates = top.stream()
//                .map(c -> toLocalizeCandidate(c))
//                .toList();
//
//        if (ambiguous) {
//            return IndoorLocalizeResponse.builder()
//                    .status(IndoorLocalizeStatus.AMBIGUOUS)
//                    .candidates(candidates)
//                    .reason(IndoorLocalizeReason.IMAGE_KEY_DUPLICATE)
//                    .build();
//        }
//
//        IndoorLocalizeBest bestDto = toLocalizeBest(best);
//
//        // 8) response 반환
//        return IndoorLocalizeResponse.builder()
//                .status(IndoorLocalizeStatus.SUCCESS)
//                .best(bestDto)
//                .candidates(candidates)
//                .build();
//    }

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
        List<IndoorPoint> polyline = buildPolyline(start, startNode, nodePath, destination);

        // 6) polyline -> waypoints
        IndoorRouteOptions options = request.getOptions() != null ? request.getOptions() : new IndoorRouteOptions();
        double spacing = options.getWaypointSpacingMeters() != null ? options.getWaypointSpacingMeters() : 1.5;
        double turnThreshold = options.getTurnAngleThresholdDeg() != null ? options.getTurnAngleThresholdDeg() : 35.0;

        List<IndoorWaypoint> waypoints = buildWaypoints(polyline, spacing);
        List<IndoorPoint> turnPolyline = buildTurnPolyline(startNode, nodePath, destination);
        List<IndoorTurn> turns = buildTurns(turnPolyline, waypoints, turnThreshold);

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

    private List<IndoorPoint> buildPolyline(IndoorPoint start, IndoorNode startNode, List<IndoorNode> nodePath, IndoorPoi destination) {
        List<IndoorPoint> polyline = new ArrayList<>();
        polyline.add(start);

        boolean skipFirst = startNode != null
                && nodePath != null
                && !nodePath.isEmpty()
                && startNode.getNodeId() != null
                && startNode.getNodeId().equals(nodePath.get(0).getNodeId());

        int startIdx = skipFirst ? 1 : 0;
        for (int i = startIdx; i < nodePath.size(); i++) {
            IndoorNode n = nodePath.get(i);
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
            double curG = gScore.getOrDefault(curId, Double.POSITIVE_INFINITY);
            double curF = curG + heuristic(nodeMap.get(curId), nodeMap.get(nearestNodeId));
            if (cur.dist > curF) {
                continue;
            }
            if (curId.equals(nearestNodeId)) {
                break;
            }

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
        return indoorNodeRepository.findNearestNode(mapId, start.getX(), start.getY())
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

    private List<OcrLine> getOcrLines(IndoorLocalizeRequest request) {
        OcrResultDto ocr = request.getOcrResult();
        if (ocr == null) {
            return List.of();
        }
        List<OcrLineDto> lines = ocr.lines() == null ? List.of() : ocr.lines();
        if (!lines.isEmpty()) {
            return lines.stream()
                    .map(l -> new OcrLine(l.text(), l.confidence()))
                    .toList();
        }
        String raw = ocr.rawText();
        if (raw == null || raw.isBlank()) {
            return List.of();
        }
        return List.of(new OcrLine(raw, 1.0));
    }

//    private List<OcrToken> buildOcrTokens(List<OcrLine> lines) {
//        List<OcrToken> tokens = new ArrayList<>();
//        for (OcrLine line : lines) {
//            Set<String> variants = buildTextVariants(line.text);
//            tokens.add(new OcrToken(variants, line.confidence));
//        }
//        return tokens;
//    }
//
//    private double scoreLandmark(IndoorLandmark lm, List<OcrToken> tokens) {
//        Set<String> lmVariants = new HashSet<>();
//        lmVariants.addAll(buildTextVariants(lm.getCanonicalText()));
//        for (String a : parseAliases(lm.getAliases())) {
//            lmVariants.addAll(buildTextVariants(a));
//        }
//
//        double best = 0.0;
//        Double bestConf = null;
//        for (OcrToken t : tokens) {
//            for (String o : t.variants) {
//                for (String l : lmVariants) {
//                    double s = matchScore(o, l);
//                    if (s > best) {
//                        best = s;
//                        bestConf = t.confidence;
//                    }
//                }
//            }
//        }
//
//        if (best <= 0.0) return 0.0;
//        double confWeight = bestConf == null ? 1.0 : (0.5 + 0.5 * bestConf);
//        return best * confWeight;
//    }

//    private double matchScore(String ocr, String lm) {
//        if (ocr == null || lm == null) return 0.0;
//        if (ocr.equals(lm)) return 1.0;
//        if (ocr.contains(lm) || lm.contains(ocr)) return 0.8;
//        return 0.0;
//    }

//    private Set<String> buildTextVariants(String text) {
//        Set<String> variants = new HashSet<>();
//        if (text == null) return variants;
//        String trimmed = text.trim();
//        if (trimmed.isEmpty()) return variants;
//
//        variants.add(trimmed);
//        String normalized = normalizeText(trimmed);
//        variants.add(normalized);
//
//        // 숫자+호 처리
//        if (normalized.endsWith("HO")) {
//            variants.add(normalized.replace("HO", ""));
//        }
//        if (normalized.matches("\\d+")) {
//            variants.add(normalized + "HO");
//        }
//        return variants;
//    }

    private String pickBestOcrText(List<OcrLine> lines) {
        if (lines == null || lines.isEmpty()) return null;
        String best = null;
        int bestLen = -1;
        for (OcrLine l : lines) {
            if (l == null || l.text == null) continue;
            String t = l.text.trim();
            if (t.isEmpty()) continue;
            int len = t.length();
            if (len > bestLen) {
                bestLen = len;
                best = t;
            }
        }
        return best;
    }

    private String normalizeText(String text) {
        String upper = text.toUpperCase();
        upper = upper.replaceAll("\\s+", "");
        upper = upper.replaceAll("[^0-9A-Z가-힣]", "");
        upper = upper.replace("호", "HO");
        return upper;
    }

    private IndoorLocalizeCandidate toLocalizeCandidate(CandidateScore c) {
        IndoorLandmark lm = c.landmark;
        return IndoorLocalizeCandidate.builder()
                .landmarkId(lm.getLandmarkId())
                .imageKey(lm.getImageKey())
                .canonicalText(lm.getCanonicalText())
                .x(lm.getX())
                .y(lm.getY())
                .yawDeg(lm.getYawDeg())
                .score(c.score)
                .build();
    }

    private IndoorLocalizeBest toLocalizeBest(CandidateScore c) {
        IndoorLandmark lm = c.landmark;
        return IndoorLocalizeBest.builder()
                .landmarkId(lm.getLandmarkId())
                .imageKey(lm.getImageKey())
                .canonicalText(lm.getCanonicalText())
                .x(lm.getX())
                .y(lm.getY())
                .yawDeg(lm.getYawDeg())
                .score(c.score)
                .build();
    }

    private IndoorLandmark toIndoorLandmark(IndoorLandmarkSimilarityRepository v) {
        return IndoorLandmark.builder()
                .landmarkId(v.getLandmarkId())
                .mapId(v.getMapId())
                .canonicalText(v.getCanonicalText())
                .aliases(v.getAliases())
                .x(v.getX())
                .y(v.getY())
                .priority(v.getPriority() == null ? 0 : v.getPriority())
                .imageKey(v.getImageKey())
                .yawDeg(v.getYawDeg())
                .build();
    }

    private List<IndoorWaypoint> buildWaypoints(List<IndoorPoint> polyline, double spacingMeters) {
        if (polyline == null || polyline.isEmpty()) return List.of();
        double spacing = spacingMeters > 0 ? spacingMeters : 1.5;

        List<IndoorWaypoint> wps = new ArrayList<>();
        int idx = 0;

        IndoorPoint first = polyline.get(0);
        wps.add(new IndoorWaypoint(idx++, first.getX(), first.getY(), IndoorWaypointKind.START));

        double carry = 0.0;

        for (int i = 0; i < polyline.size() - 1; i++) {
            IndoorPoint a = polyline.get(i);
            IndoorPoint b = polyline.get(i + 1);

            double segLen = dist(a.getX(), a.getY(), b.getX(), b.getY());
            if (segLen <= 1e-9) continue;

            double dx = b.getX() - a.getX();
            double dy = b.getY() - a.getY();

            double traveled = 0.0;
            double next = spacing - carry;
            while (next <= segLen) {
                double t = next / segLen;
                double x = a.getX() + t * dx;
                double y = a.getY() + t * dy;
                wps.add(new IndoorWaypoint(idx++, x, y, IndoorWaypointKind.PATH));
                traveled = next;
                next += spacing;
            }

            double remaining = segLen - traveled;
            carry = (remaining <= 1e-9) ? 0.0 : remaining;
            if (carry >= spacing) carry = carry % spacing;
        }

        IndoorPoint last = polyline.get(polyline.size() - 1);
        IndoorWaypoint tail = wps.get(wps.size() - 1);

        if (samePoint(tail.getX(), tail.getY(), last.getX(), last.getY())) {
            wps.set(wps.size() - 1, new IndoorWaypoint(tail.getIdx(), tail.getX(), tail.getY(), IndoorWaypointKind.DEST));
        } else {
            wps.add(new IndoorWaypoint(idx, last.getX(), last.getY(), IndoorWaypointKind.DEST));
        }

        return wps;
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

    private List<IndoorPoint> buildTurnPolyline(IndoorNode startNode, List<IndoorNode> nodePath, IndoorPoi destination) {
        List<IndoorPoint> turnPolyline = new ArrayList<>();

        boolean skipFirst = startNode != null
                && nodePath != null
                && !nodePath.isEmpty()
                && startNode.getNodeId() != null
                && startNode.getNodeId().equals(nodePath.get(0).getNodeId());

        // 출발지
        if (!skipFirst) {
            turnPolyline.add(new IndoorPoint(startNode.getX(), startNode.getY()));
        }

        for (IndoorNode n : nodePath) {
            turnPolyline.add(new IndoorPoint(n.getX(), n.getY()));
        }

        // 목적지
        turnPolyline.add(new IndoorPoint(destination.getX(), destination.getY()));
        return turnPolyline;
    }

    private void addEdge(Map<Long, List<EdgeRef>> graph, Long from, Long to, Double weightMeters, Map<Long, IndoorNode> nodeMap) {
        IndoorNode a = nodeMap.get(from);
        IndoorNode b = nodeMap.get(to);
        if (a == null || b == null) return;
        double w = weightMeters != null ? weightMeters : dist(a.getX(), a.getY(), b.getX(), b.getY());
        graph.computeIfAbsent(from, k -> new ArrayList<>()).add(new EdgeRef(to, w));
    }

    private static class OcrLine {
        private final String text;
        private final Double confidence;

        private OcrLine(String text, Double confidence) {
            this.text = text;
            this.confidence = confidence;
        }
    }

//    private static class OcrToken {
//        private final Set<String> variants;
//        private final Double confidence;
//
//        private OcrToken(Set<String> variants, Double confidence) {
//            this.variants = variants;
//            this.confidence = confidence;
//        }
//    }

    private static class CandidateScore {
        private final IndoorLandmark landmark;
        private final double score;

        private CandidateScore(IndoorLandmark landmark, double score) {
            this.landmark = landmark;
            this.score = score;
        }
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
