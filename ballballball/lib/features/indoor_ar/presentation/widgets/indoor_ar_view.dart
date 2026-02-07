import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:vector_math/vector_math_64.dart' show Matrix4, Vector3;
import 'package:ar_flutter_plugin_plus/widgets/ar_view.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin_plus/datatypes/config_planedetection.dart';
import 'package:ar_flutter_plugin_plus/datatypes/node_types.dart';
import 'package:ar_flutter_plugin_plus/models/ar_node.dart';
import '../../data/dto/indoor_localize_request_dto.dart';
import '../../data/dto/indoor_route_request_dto.dart';
import '../../domain/entity/indoor_landmark_entity.dart';
import '../../domain/entity/indoor_poi_entity.dart';
import '../../domain/entity/indoor_localize_entity.dart';
import '../../domain/entity/indoor_route_entity.dart';
import '../ocr/indoor_ocr_service.dart';
import '../provider/indoor_ar_provider.dart';

class IndoorArView extends ConsumerStatefulWidget {
  const IndoorArView({
    super.key,
    this.debugOcrText,
    this.debugDestinationPoiId,
    this.mapId,
  });

  final String? debugOcrText;
  final int? debugDestinationPoiId;
  final int? mapId;

  @override
  ConsumerState<IndoorArView> createState() => _IndoorArViewState();
}

class _IndoorArViewState extends ConsumerState<IndoorArView>
    with WidgetsBindingObserver {
  static const String _arrowModelUrl =
      'assets/models/source/carArrow.glb';
  ARSessionManager? _sessionManager;
  ARObjectManager? _objectManager;
  ARAnchorManager? _anchorManager;
  ARLocationManager? _locationManager;
  Key _arViewKey = UniqueKey();
  final List<ARNode> _routeNodes = [];
  IndoorRouteEntity? _pendingRoute;
  String? _renderedRouteId;
  bool _assetChecked = false;
  Timer? _arPoseTimer;
  Vector3? _cameraStart;
  Vector3? _lastPose;
  Vector3? _lastPoseForDist;
  double? _cameraYawAtRender;
  double _accumulatedDist = 0.0;
  double _cameraYawRad = 0.0;
  double _lastRenderYawRad = 0.0;
  double _calibratedYawOffsetRad = 0.0;
  Vector3? _mapAnchorWorld;
  IndoorPointDto? _mapAnchorMap;
  double _mapAnchorYawRad = 0.0;
  double _lastProjectedMeters = 0.0;
  double? _lastAnchorYawDeg;
  int _poseStaleCount = 0;
  int _lastStartIdx = -1;
  bool _renderInFlight = false;
  int? _pendingStartIdx;
  double _waypointSpacingMeters = 3.0;
  double _mapToArScale = 1.0;
  IndoorWaypointEntity? _routeOrigin;
  String _trackingState = 'UNKNOWN';
  static const bool _requireTracking = false;
  bool _requested = false;
  _ArFlowStep _step = _ArFlowStep.selectDestination;
  _DestinationOption? _selectedDestination;
  bool _arrived = false;
  IndoorPointDto? _manualStart;
  String? _manualStartLabel;
  IndoorPointDto? _lastConfirmedPoint;
  Timer? _localizeTimer;
  bool _localizeInFlight = false;
  OcrResultDto? _lastOcrResult;
  Matrix4? _lastOcrPose;
  late final IndoorOcrService _ocrService;
  bool _ambiguousDialogOpen = false;
  String? _lastAmbiguousKey;
  bool _needsInitialTurn = false;
  bool _pendingAnchorInit = false;
  static const bool _logRoutePoints = true;
  static const bool _renderAllWaypoints = false;
  static const double _anchorForwardOffsetMeters = 1.0;

  @override
  void initState() {
    super.initState();
    _ocrService = IndoorOcrService();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_step == _ArFlowStep.selectDestination) {
        ref.read(indoorArNotifierProvider.notifier).fetchPois(
              mapId: widget.mapId ?? 1,
            );
        ref.read(indoorArNotifierProvider.notifier).fetchLandmarks(
              mapId: widget.mapId ?? 1,
              type: 'OCR',
              limit: 200,
              offset: 0,
            );
      }
    });
  }

  @override
  void dispose() {
    _localizeTimer?.cancel();
    _arPoseTimer?.cancel();
    _ocrService.dispose();
    _sessionManager?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _restartArView();
    }
  }

  void _restartArView() {
    setState(() {
    _sessionManager?.dispose();
    _sessionManager = null;
    _objectManager = null;
    _anchorManager = null;
    _locationManager = null;
      _routeNodes.clear();
      _renderedRouteId = null;
      _pendingRoute = null;
      _assetChecked = false;
      _arPoseTimer?.cancel();
      _arPoseTimer = null;
      _cameraStart = null;
      _lastPose = null;
      _lastPoseForDist = null;
      _accumulatedDist = 0.0;
      _cameraYawRad = 0.0;
      _cameraYawAtRender = null;
      _lastRenderYawRad = 0.0;
      _calibratedYawOffsetRad = 0.0;
      _mapAnchorWorld = null;
      _mapAnchorMap = null;
      _mapAnchorYawRad = 0.0;
      _lastAnchorYawDeg = null;
      _lastProjectedMeters = 0.0;
      _needsInitialTurn = false;
      _pendingAnchorInit = false;
      _poseStaleCount = 0;
      _lastStartIdx = -1;
      _arViewKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(indoorArNotifierProvider);
    final pois = state.maybeMap(
      loaded: (s) => s.pois,
      orElse: () => const <IndoorPoiEntity>[],
    );
    final landmarks = state.maybeMap(
      loaded: (s) => s.landmarks,
      orElse: () => const <IndoorLandmarkEntity>[],
    );
    final mapId = state.maybeMap(
      loaded: (s) => s.mapId,
      orElse: () => null,
    ) ?? widget.mapId ?? 1;
    final isLoading = state.maybeMap(
      loading: (_) => true,
      orElse: () => false,
    );

    ref.listen(indoorArNotifierProvider, (prev, next) {
      next.mapOrNull(
        loaded: (state) {
          final localize = state.localize;
          final route = state.route;

          if (route != null) {
            setState(() => _step = _ArFlowStep.navigating);
            _localizeTimer?.cancel();
            _localizeInFlight = false;
            _pendingAnchorInit = true;
            _tryInitAnchor();
            _renderRouteAr(route);
            _startPoseTracking(route);
            return;
          }

          if (localize == null) {
            _localizeInFlight = false;
            return;
          }

          if (localize.status == 'AMBIGUOUS' &&
              localize.candidates.isNotEmpty) {
            setState(() => _step = _ArFlowStep.localizing);
            _handleAmbiguous(mapId, localize);
            _localizeInFlight = false;
            return;
          }

          if (localize.status == 'SUCCESS' && localize.best != null) {
            setState(() => _step = _ArFlowStep.confirmLocation);
            debugPrint('[ANCHOR] localize success best=${localize.best!.canonicalText}');
            final yawDeg = localize.best!.yawDeg;
            if (yawDeg != null) {
              _calibratedYawOffsetRad = yawDeg * pi / 180.0;
              _lastRenderYawRad = 0.0;
            }
            _pendingAnchorInit = true;
            _tryInitAnchor();
            _handleAutoRelocalize(mapId, localize.best!);
            _localizeInFlight = false;
          } else {
            setState(() => _step = _ArFlowStep.localizing);
            _localizeInFlight = false;
          }
        },
      );
      next.mapOrNull(
        error: (_) {
          _localizeInFlight = false;
        },
      );
    });

    return Stack(
      children: [
        if (_step == _ArFlowStep.navigating ||
            _step == _ArFlowStep.arrived ||
            _step == _ArFlowStep.confirmLocation ||
            _step == _ArFlowStep.localizing)
          ARView(
            key: _arViewKey,
            onARViewCreated: _onARViewCreated,
            planeDetectionConfig: PlaneDetectionConfig.horizontalAndVertical,
          ),
        Positioned(
          top: 12,
          left: 16,
          child: _ExitButton(
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ),
        if (_step == _ArFlowStep.navigating ||
            _step == _ArFlowStep.confirmLocation ||
            _step == _ArFlowStep.localizing)
          Positioned(
            top: 12,
            right: 16,
            child: _AnchorResetButton(
              onPressed: _resetMapAnchor,
            ),
          ),
        Positioned(
          top: 56,
          right: 16,
          child: _TrackingBadge(status: _trackingState),
        ),
        if (_step == _ArFlowStep.selectDestination)
          _DestinationSelector(
            items: pois,
            isLoading: isLoading,
            onSelect: _onDestinationSelected,
          ),
        if (_step == _ArFlowStep.localizing)
          const _GuideBanner(
            text: '가까운 표지판을 카메라에 보여주세요.',
          ),
        if (_step == _ArFlowStep.confirmLocation)
          _ConfirmPanel(
            currentLocationName: _manualStartLabel ??
                state.maybeMap(
                  loaded: (s) => s.localize?.best?.canonicalText,
                  orElse: () => null,
                ) ??
                '인식 중',
            selectedName: _selectedDestination?.name ?? '선택한 목적지',
            onConfirm: () => _onConfirmLocation(mapId),
            onRetry: _onRetryLocalize,
          ),
        if (_step == _ArFlowStep.navigating)
          _NavigationPanel(
            destinationName: _selectedDestination?.name ?? '목적지',
            onArrived: _onArrived,
          ),
        if (_step == _ArFlowStep.navigating && _needsInitialTurn)
          const _GuideBanner(
            text: '회전하세요.',
          ),
        if (_step == _ArFlowStep.arrived)
          _ArrivedPanel(
            onExit: () => Navigator.of(context).maybePop(),
          ),
      ],
    );
  }

  void _onARViewCreated(
    ARSessionManager sessionManager,
    ARObjectManager objectManager,
    ARAnchorManager anchorManager,
    ARLocationManager locationManager,
  ) {
    debugPrint('[AR] onARViewCreated step=$_step key=$_arViewKey');
    _sessionManager = sessionManager;
    _objectManager = objectManager;
    _anchorManager = anchorManager;
    _locationManager = locationManager;

    _sessionManager?.onInitialize(
      showFeaturePoints: false,
      showPlanes: false,
      showWorldOrigin: false,
      handleTaps: false,
    );
    _objectManager?.onInitialize();
    _sessionManager?.onTrackingStateChanged = (state, reason) {
      _trackingState = state;
      debugPrint('[AR] tracking state=$state reason=$reason');
      if (_requireTracking && state != 'TRACKING') {
        _cameraStart = null;
      }
      if (state == 'TRACKING' && _mapAnchorWorld == null) {
        _tryInitAnchor();
      }
    };

    final state = ref.read(indoorArNotifierProvider);
    final route = state.mapOrNull(loaded: (s) => s.route);
    if (route != null) {
      _renderRouteAr(route);
    } else if (_pendingRoute != null) {
      _renderRouteAr(_pendingRoute!);
      _pendingRoute = null;
    }

    if (_step == _ArFlowStep.localizing) {
      _runAutoLocalize(forceCapture: true);
    }

    final localize = state.mapOrNull(loaded: (s) => s.localize);
    final best = localize?.best;
    if (best != null && _mapAnchorWorld == null) {
      _initMapAnchorFromPose(best);
    }
  }

  Future<void> _renderRouteAr(IndoorRouteEntity route) async {
    debugPrint('[AR] renderRoute routeId=${route.routeId} waypoints=${route.waypoints.length}');
    if (_objectManager == null) {
      debugPrint('[AR] objectManager null, pending route');
      _pendingRoute = route;
      return;
    }
    if (_renderedRouteId == route.routeId) return;
    _renderedRouteId = route.routeId;
    _routeOrigin = route.waypoints.isNotEmpty ? route.waypoints.first : null;
    _lastPoseForDist = null;
    _accumulatedDist = 0.0;
    _cameraYawRad = 0.0;
    _cameraYawAtRender = null;
    _lastRenderYawRad = 0.0;
    _calibratedYawOffsetRad = 0.0;
    _mapAnchorWorld = null;
    _mapAnchorMap = null;
    _mapAnchorYawRad = 0.0;
    _lastAnchorYawDeg = null;
    _cameraYawAtRender = null;
    _lastProjectedMeters = 0.0;
    _needsInitialTurn = false;

    if (!_assetChecked) {
      _assetChecked = true;
      try {
        final bytes = await rootBundle.load(_arrowModelUrl);
        debugPrint('[AR] asset load ok bytes=${bytes.lengthInBytes}');
      } catch (e) {
        debugPrint('[AR] asset load failed: $e');
        return;
      }
    }

    _waypointSpacingMeters = _inferWaypointSpacing(route.waypoints, fallback: 3.0);
    _mapToArScale = _estimateMapScale(route.waypoints, _waypointSpacingMeters);
    if (_logRoutePoints) {
      _logRoute(route);
    }
    if (_renderAllWaypoints) {
      await _renderRouteWindow(route, 0, force: true);
    } else {
      await _renderRouteWindow(route, 0);
    }
  }

  double _estimateMapScale(
      List<IndoorWaypointEntity> waypoints, double desiredSpacingMeters) {
    if (waypoints.length < 2) return 1.0;
    final a = waypoints[0];
    final b = waypoints[1];
    final dx = b.x - a.x;
    final dy = b.y - a.y;
    final dist = sqrt(dx * dx + dy * dy);
    if (dist <= 1e-6) return 1.0;
    return desiredSpacingMeters / dist;
  }

  double _inferWaypointSpacing(
    List<IndoorWaypointEntity> waypoints, {
    required double fallback,
  }) {
    if (waypoints.length < 2) return fallback;
    double sum = 0.0;
    int count = 0;
    for (var i = 1; i < waypoints.length; i++) {
      final a = waypoints[i - 1];
      final b = waypoints[i];
      final dx = b.x - a.x;
      final dy = b.y - a.y;
      final d = sqrt(dx * dx + dy * dy);
      if (d <= 1e-6) continue;
      sum += d;
      count += 1;
      if (count >= 5) break;
    }
    if (count == 0) return fallback;
    return sum / count;
  }

  IndoorPointDto _applyAnchorOffset(IndoorPointDto point, {double? yawRad}) {
    if (_anchorForwardOffsetMeters == 0.0 || yawRad == null) {
      return point;
    }
    final ox = cos(yawRad) * _anchorForwardOffsetMeters;
    final oy = sin(yawRad) * _anchorForwardOffsetMeters;
    return IndoorPointDto(x: point.x + ox, y: point.y + oy);
  }

  double _resolveMapYawRad({double? yawDeg, IndoorRouteEntity? route}) {
    if (yawDeg != null) {
      return yawDeg * pi / 180.0;
    }
    if (route != null && route.polyline.length >= 2) {
      return _mapYawFromRoute(route);
    }
    return 0.0;
  }

  double _mapYawFromRoute(IndoorRouteEntity route) {
    final poly = route.polyline;
    if (poly.length < 2) return 0.0;
    final a = poly[0];
    final b = poly[1];
    final dx = b.x - a.x;
    final dy = b.y - a.y;
    // Map convention: 0 rad = +Y axis (up). Positive rotates toward +X (right).
    return atan2(dx, dy);
  }

  void _logRoute(IndoorRouteEntity route) {
    debugPrint('[AR] route polyline count=${route.polyline.length}');
    for (var i = 0; i < route.polyline.length; i++) {
      final p = route.polyline[i];
      debugPrint('[AR] poly[$i] x=${p.x.toStringAsFixed(3)} y=${p.y.toStringAsFixed(3)}');
    }
    debugPrint('[AR] route waypoints count=${route.waypoints.length}');
    for (var i = 0; i < route.waypoints.length; i++) {
      final w = route.waypoints[i];
      debugPrint('[AR] wp[$i] idx=${w.idx} kind=${w.kind} x=${w.x.toStringAsFixed(3)} y=${w.y.toStringAsFixed(3)}');
    }
  }

  Future<Matrix4?> _getAnchorPose() async {
    if (_lastOcrPose != null) {
      final pose = _lastOcrPose;
      _lastOcrPose = null;
      debugPrint('[ANCHOR] use ocr pose');
      return pose;
    }
    return _sessionManager?.getCameraPose();
  }

  Future<void> _renderRouteWindow(
    IndoorRouteEntity route,
    int startIdx, {
    bool force = false,
  }
  ) async {
    if (_objectManager == null) return;
    if (!force && startIdx == _lastStartIdx) {
      debugPrint('[AR] render skip: startIdx unchanged ($startIdx)');
      return;
    }
    if (_renderInFlight) {
      _pendingStartIdx = startIdx;
      debugPrint('[AR] render queued: startIdx=$startIdx inFlight=true');
      return;
    }
    _renderInFlight = true;

    await Future.delayed(const Duration(milliseconds: 300));

    for (final node in _routeNodes) {
      _objectManager?.removeNode(node);
    }
    _routeNodes.clear();

    final waypoints = route.waypoints;
    if (waypoints.isEmpty) return;

    final clampedStart = startIdx
        .clamp(0, max(0, waypoints.length - 1))
        .toInt();
    final window = _renderAllWaypoints
        ? waypoints.toList(growable: false)
        : waypoints.skip(clampedStart).take(5).toList(growable: false);
    final originX = _mapAnchorMap?.x ?? (_routeOrigin?.x ?? waypoints.first.x);
    final originY = _mapAnchorMap?.y ?? (_routeOrigin?.y ?? waypoints.first.y);
    final baseOffset = _mapAnchorWorld == null
        ? Vector3(0, -0.2, -1.0)
        : Vector3(0, -0.2, 0);

    // Model orientation: adjust pitch so arrows lie flat on the floor.
    const modelPitchRad = -pi / 2;
    const modelYawOffsetRad = -pi / 2;
    double lastYawRad = 0.0;
    for (var i = 0; i < window.length; i++) {
      final wp = window[i];
      final dx = (wp.x - originX) * _mapToArScale;
      final dz = (wp.y - originY) * _mapToArScale;
      final local = _mapVectorToAr(dx, dz);
      final yawForRender = _mapAnchorWorld == null
          ? (_cameraYawAtRender ?? _cameraYawRad)
          : _mapAnchorYawRad;
      if (_mapAnchorWorld == null && _cameraYawAtRender == null) {
        _cameraYawAtRender = _cameraYawRad;
        debugPrint('[AR] lock yaw for render=${_cameraYawAtRender! * 180 / pi}');
      }
      final rotated = _mapAnchorWorld == null
          ? _rotateByYaw(local, yawForRender - _calibratedYawOffsetRad)
          : _rotateByYaw(local, yawForRender);
      final position = _mapAnchorWorld == null
          ? rotated + baseOffset
          : (_mapAnchorWorld! + rotated + baseOffset);

      // Orient arrow to face next waypoint direction
      final nextWp = i + 1 < window.length ? window[i + 1] : wp;
      final ndx = (nextWp.x - wp.x) * _mapToArScale;
      final ndz = (nextWp.y - wp.y) * _mapToArScale;
      final dirLocal = _mapVectorToAr(ndx, ndz);
      final dirRotated = _mapAnchorWorld == null
          ? _rotateByYaw(dirLocal, yawForRender - _calibratedYawOffsetRad)
          : _rotateByYaw(dirLocal, yawForRender);
      final dirLenSq = dirRotated.length2;
      final yawRad = dirLenSq < 1e-6 ? lastYawRad : atan2(dirRotated.x, -dirRotated.z);
      lastYawRad = yawRad;
      final node = ARNode(
        type: NodeType.localGLB,
        uri: _arrowModelUrl,
        position: position,
        eulerAngles: Vector3(modelPitchRad, yawRad + modelYawOffsetRad, 0),
        scale: Vector3.all(0.28),
      );
      final added = await _objectManager?.addNode(node);
      debugPrint('[AR] addNode idx=${clampedStart + i} success=$added uri=$_arrowModelUrl pos=${node.position}');
      if (added == true) {
        _routeNodes.add(node);
      }
    }

    _lastStartIdx = startIdx;
    _renderInFlight = false;
    if (_pendingStartIdx != null && _pendingStartIdx != _lastStartIdx) {
      final nextIdx = _pendingStartIdx!;
      _pendingStartIdx = null;
      await _renderRouteWindow(route, nextIdx);
      return;
    }
    _pendingStartIdx = null;
  }

  Vector3 _rotateByYaw(Vector3 v, double yawRad) {
    final cosY = cos(yawRad);
    final sinY = sin(yawRad);
    final x = v.x * cosY - v.z * sinY;
    final z = v.x * sinY + v.z * cosY;
    return Vector3(x, v.y, z);
  }

  Vector3 _mapVectorToAr(double dx, double dz) {
    // Map (x,y) -> AR (x,z). If yawDeg==0 landmarks are used, flip X only for that case.
    final flipX = _lastAnchorYawDeg != null && _lastAnchorYawDeg!.abs() < 1e-3;
    final mappedX = flipX ? -dx : dx;
    return Vector3(mappedX, 0, -dz);
  }

  double _extractYawFromPose(Matrix4 pose) {
    final rot = pose.getRotation();
    return atan2(rot.entry(0, 2), rot.entry(0, 0));
  }

  double _headingYawForRoute(IndoorRouteEntity route) {
    final poly = route.polyline;
    if (poly.length < 2) return 0.0;
    final a = poly[0];
    final b = poly[1];
    final dx = b.x - a.x;
    final dy = b.y - a.y;
    final v = _mapVectorToAr(dx, dy);
    return atan2(v.x, -v.z);
  }

  double _angleDiffRad(double a, double b) {
    double d = a - b;
    while (d > pi) d -= 2 * pi;
    while (d < -pi) d += 2 * pi;
    return d;
  }

  double _projectedMetersOnRoute(IndoorRouteEntity route, IndoorPointDto currentMap) {
    final poly = route.polyline;
    if (poly.length < 2) return _lastProjectedMeters;

    double bestDistSq = double.infinity;
    double bestMeters = _lastProjectedMeters;
    double accum = 0.0;

    for (var i = 0; i < poly.length - 1; i++) {
      final a = poly[i];
      final b = poly[i + 1];
      final ax = a.x;
      final ay = a.y;
      final bx = b.x;
      final by = b.y;
      final vx = bx - ax;
      final vy = by - ay;
      final segLenSq = vx * vx + vy * vy;
      if (segLenSq <= 1e-9) continue;

      final wx = currentMap.x - ax;
      final wy = currentMap.y - ay;
      double t = (wx * vx + wy * vy) / segLenSq;
      if (t < 0.0) t = 0.0;
      if (t > 1.0) t = 1.0;

      final px = ax + t * vx;
      final py = ay + t * vy;
      final dx = currentMap.x - px;
      final dy = currentMap.y - py;
      final distSq = dx * dx + dy * dy;

      if (distSq < bestDistSq) {
        bestDistSq = distSq;
        bestMeters = accum + sqrt(segLenSq) * t;
      }

      accum += sqrt(segLenSq);
    }

    _lastProjectedMeters = bestMeters;
    return bestMeters;
  }

  Future<void> _initMapAnchorFromPose(IndoorLocalizeItemEntity best) async {
    debugPrint('[ANCHOR] init start best=${best.canonicalText}');
    if (_mapAnchorWorld != null) {
      debugPrint('[ANCHOR] skip: already set');
      return;
    }
    if (_trackingState != 'TRACKING') {
      debugPrint('[ANCHOR] skip: tracking=$_trackingState');
      return;
    }
    if (_sessionManager == null) return;
    final pose = await _sessionManager!.getCameraPose();
    if (pose == null) {
      debugPrint('[ANCHOR] skip: pose=null');
      return;
    }
    final world = pose.getTranslation();
    if (world == null) {
      debugPrint('[ANCHOR] skip: world=null');
      return;
    }
    final cameraYaw = _extractYawFromPose(pose);
    final route = ref.read(indoorArNotifierProvider).mapOrNull(
          loaded: (s) => s.route,
        );
    final mapYawRad = _resolveMapYawRad(yawDeg: best.yawDeg, route: route);
    final anchorMapPoint = _applyAnchorOffset(
      IndoorPointDto(x: best.x, y: best.y),
      yawRad: mapYawRad,
    );
    _mapAnchorWorld = world;
    _mapAnchorMap = anchorMapPoint;
    _mapAnchorYawRad = cameraYaw - mapYawRad;
    _lastAnchorYawDeg = best.yawDeg;
    _cameraYawAtRender = null;
    _lastRenderYawRad = 0.0;
    _lastProjectedMeters = 0.0;
    debugPrint('[ANCHOR] set world=$world map=(${anchorMapPoint.x},${anchorMapPoint.y}) yawDeg=${best.yawDeg} cameraYaw=${cameraYaw * 180 / pi}');

    if (route != null) {
      _renderedRouteId = null;
      _renderRouteAr(route);
    }
  }

  Future<void> _initMapAnchorFromPoint(IndoorPointDto point, {double? yawDeg}) async {
    debugPrint('[ANCHOR] init start mapPoint=(${point.x},${point.y}) yawDeg=$yawDeg');
    if (_mapAnchorWorld != null) {
      debugPrint('[ANCHOR] skip: already set');
      return;
    }
    if (_trackingState != 'TRACKING') {
      debugPrint('[ANCHOR] skip: tracking=$_trackingState');
      return;
    }
    if (_sessionManager == null) return;
    final pose = await _getAnchorPose();
    if (pose == null) {
      debugPrint('[ANCHOR] skip: pose=null');
      return;
    }
    final world = pose.getTranslation();
    if (world == null) {
      debugPrint('[ANCHOR] skip: world=null');
      return;
    }
    final cameraYaw = _extractYawFromPose(pose);
    final route = ref.read(indoorArNotifierProvider).mapOrNull(
          loaded: (s) => s.route,
        );
    final mapYawRad = _resolveMapYawRad(yawDeg: yawDeg, route: route);
    final anchorMapPoint = _applyAnchorOffset(point, yawRad: mapYawRad);
    _mapAnchorWorld = world;
    _mapAnchorMap = anchorMapPoint;
    _mapAnchorYawRad = cameraYaw - mapYawRad;
    _cameraYawAtRender = null;
    _lastRenderYawRad = 0.0;
    _lastProjectedMeters = 0.0;
    debugPrint('[ANCHOR] set world=$world map=(${anchorMapPoint.x},${anchorMapPoint.y}) yawDeg=$yawDeg cameraYaw=${cameraYaw * 180 / pi}');

    if (route != null) {
      _renderedRouteId = null;
      _renderRouteAr(route);
    }
  }

  void _tryInitAnchor() {
    if (!_pendingAnchorInit) return;
    debugPrint('[ANCHOR] try step=$_step tracking=$_trackingState');
    if (_mapAnchorWorld != null) {
      debugPrint('[ANCHOR] skip: already set');
      _pendingAnchorInit = false;
      return;
    }
    if (_trackingState != 'TRACKING') {
      debugPrint('[ANCHOR] pending: tracking=$_trackingState');
      return;
    }
    if (_sessionManager == null) {
      debugPrint('[ANCHOR] pending: sessionManager null');
      return;
    }
    final localize = ref.read(indoorArNotifierProvider).mapOrNull(
          loaded: (s) => s.localize,
        );
    final best = localize?.best;
    debugPrint('[ANCHOR] try best=${best?.canonicalText}');
    if (best == null) {
      final fallback = _lastConfirmedPoint ?? _manualStart;
      if (fallback == null) {
        debugPrint('[ANCHOR] pending: best null');
        return;
      }
      _pendingAnchorInit = false;
      _initMapAnchorFromPoint(fallback);
      return;
    }
    _pendingAnchorInit = false;
    _initMapAnchorFromPose(best);
  }

  void _startPoseTracking(IndoorRouteEntity route) {
    _arPoseTimer?.cancel();
    _arPoseTimer = Timer.periodic(const Duration(milliseconds: 500), (_) async {
      if (_step != _ArFlowStep.navigating) return;
      if (_sessionManager == null) return;
      if (_requireTracking && _trackingState != 'TRACKING') return;

      if (_pendingAnchorInit && _trackingState == 'TRACKING') {
        _tryInitAnchor();
      }

    final pose = await _getAnchorPose();
      final current = pose?.getTranslation();
      if (current == null) {
        debugPrint('[AR] pose=null tracking=$_trackingState');
        return;
      }
      if (pose != null) {
        _cameraYawRad = _extractYawFromPose(pose);
      }

      final routeYaw = _headingYawForRoute(route);
      final yawDelta = _angleDiffRad(_cameraYawRad, routeYaw).abs();
      _needsInitialTurn = yawDelta > (45 * pi / 180.0);

      double? delta;
      if (_lastPose != null) {
        delta = (current - _lastPose!).length;
        if (delta < 1e-4) {
          _poseStaleCount += 1;
        } else {
          _poseStaleCount = 0;
        }
      }
      _lastPose = current;

      if (_lastPoseForDist != null) {
        _accumulatedDist += (current - _lastPoseForDist!).length;
      }
      _lastPoseForDist = current;
      int idx;
      if (_mapAnchorWorld != null && _mapAnchorMap != null) {
        final local = _rotateByYaw(current - _mapAnchorWorld!, -_mapAnchorYawRad);
        final mapX = _mapAnchorMap!.x + (-local.x) / _mapToArScale;
        final mapY = _mapAnchorMap!.y + (-local.z) / _mapToArScale;
        final meters = _projectedMetersOnRoute(route, IndoorPointDto(x: mapX, y: mapY));
        idx = (meters / _waypointSpacingMeters).floor();
      } else {
        idx = (_accumulatedDist / _waypointSpacingMeters).floor();
      }
      debugPrint(
        '[AR] pose tracking=$_trackingState dist=${_accumulatedDist.toStringAsFixed(2)} '
        'idx=$idx startIdx=$_lastStartIdx delta=${delta?.toStringAsFixed(4)} '
        'stale=$_poseStaleCount pos=$current',
      );
      if (idx != _lastStartIdx) {
        debugPrint('[AR] idx advanced: $idx (prev=$_lastStartIdx)');
      }
      if (_renderAllWaypoints) return;
      await _renderRouteWindow(route, idx);
    });
  }

  void _resetMapAnchor() {
    _mapAnchorWorld = null;
    _mapAnchorMap = null;
    _mapAnchorYawRad = 0.0;
    _lastAnchorYawDeg = null;
    _lastProjectedMeters = 0.0;
    _needsInitialTurn = false;
    final state = ref.read(indoorArNotifierProvider);
    final best = state.mapOrNull(loaded: (s) => s.localize)?.best;
    if (best != null) {
      _initMapAnchorFromPose(best);
    }
  }

  Future<void> _runAutoLocalize({bool forceCapture = false}) async {
    if (_localizeInFlight) return;
    _localizeInFlight = true;
    _requested = true;

    final state = ref.read(indoorArNotifierProvider);
    final mapId = state.maybeMap(
      loaded: (s) => s.mapId,
      orElse: () => null,
    ) ?? widget.mapId ?? 1;

    OcrResultDto? ocrResult = _lastOcrResult;
    if (ocrResult == null && !forceCapture) {
      _localizeInFlight = false;
      return;
    }
    if (forceCapture) {
      if (_sessionManager != null) {
        _lastOcrPose = await _sessionManager!.getCameraPose();
        debugPrint('[ANCHOR] captured ocr pose=${_lastOcrPose != null}');
      }
      ocrResult = await _ocrService.captureAndRecognize();
      if (ocrResult == null) {
        _localizeInFlight = false;
        return;
      }
      _lastOcrResult = ocrResult;
    }

    debugPrint(
      '[IndoorLocalize] rawTextLen=${ocrResult!.rawText.length} '
      'lines=${ocrResult.lines.length} '
      'sample="${ocrResult.lines.isEmpty ? '' : ocrResult.lines.first.text}"',
    );

    ref.read(indoorArNotifierProvider.notifier).localize(
          IndoorLocalizeRequestDto(
            mapId: mapId,
            ocrResult: ocrResult!,
          ),
        );
  }

  bool _isEmptyOcr(OcrResultDto? ocr) {
    if (ocr == null) return true;
    if (ocr.rawText.trim().isNotEmpty) return false;
    return ocr.lines.isEmpty;
  }

  void _onDestinationSelected(_DestinationOption option) {
    setState(() {
      _selectedDestination = option;
      _step = _ArFlowStep.localizing;
      _requested = false;
      _arrived = false;
      _manualStart = null;
      _manualStartLabel = null;
      _lastConfirmedPoint = null;
      _lastOcrResult = null;
    });
    _startLocalizePolling();
    _runAutoLocalize(forceCapture: true);
  }

  void _onRetryLocalize() {
    setState(() {
      _step = _ArFlowStep.localizing;
      _requested = false;
      _lastOcrResult = null;
    });
    _startLocalizePolling();
    _runAutoLocalize(forceCapture: true);
  }

  void _onConfirmLocation(int mapId) {
    final destination = _selectedDestination;
    if (destination == null) return;

    final state = ref.read(indoorArNotifierProvider);
    final localize = state.mapOrNull(loaded: (s) => s.localize);
    final best = localize?.best;
    final start = _manualStart ??
        (best == null ? null : IndoorPointDto(x: best.x, y: best.y));
    if (start == null) return;
    _lastConfirmedPoint = start;
    _pendingAnchorInit = true;
    _tryInitAnchor();

    ref.read(indoorArNotifierProvider.notifier).createRoute(
          IndoorRouteRequestDto(
            mapId: mapId,
            start: start,
            destinationPoiId: destination.poiId,
            options: const IndoorRouteOptionsDto(
              waypointSpacingMeters: 3.0,
              turnAngleThresholdDeg: 35.0,
            ),
          ),
        );

    setState(() => _step = _ArFlowStep.navigating);
  }

  void _onArrived() {
    setState(() {
      _arrived = true;
      _step = _ArFlowStep.arrived;
    });
    _localizeTimer?.cancel();
    _arPoseTimer?.cancel();
  }

  Future<void> _handleAmbiguous(
      int mapId, IndoorLocalizeEntity localize) async {
    final key = localize.candidates.map((c) => c.landmarkId).join(',');
    if (_ambiguousDialogOpen || _lastAmbiguousKey == key) {
      return;
    }
    _ambiguousDialogOpen = true;
    _lastAmbiguousKey = key;

    final selected = await showDialog<IndoorLocalizeItemEntity>(
      context: context,
      builder: (context) =>
          _AmbiguousCandidatesDialog(candidates: localize.candidates),
    );
    _ambiguousDialogOpen = false;

    if (selected == null) return;
    _manualStart = IndoorPointDto(x: selected.x, y: selected.y);
    _onConfirmLocation(mapId);
  }

  Future<OcrResultDto?> _captureOcrFromAr() async {
    if (_sessionManager == null) return null;
    try {
      final imageProvider = await _sessionManager!.snapshot();
      if (imageProvider is MemoryImage) {
        final Uint8List bytes = imageProvider.bytes;
        return _ocrService.recognizeFromBytes(bytes);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  Future<void> _openManualInput(List<IndoorLandmarkEntity> landmarks) async {
    final result = await showDialog<IndoorLandmarkEntity>(
      context: context,
      builder: (context) => _ManualLandmarkDialog(landmarks: landmarks),
    );
    if (result == null) return;

    setState(() {
      _manualStart = IndoorPointDto(x: result.x, y: result.y);
      _manualStartLabel = result.canonicalText;
      _step = _ArFlowStep.confirmLocation;
    });
  }

  void _startLocalizePolling() {
    _localizeTimer?.cancel();
    _localizeTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_step != _ArFlowStep.localizing &&
          _step != _ArFlowStep.confirmLocation) {
        return;
      }
      _runAutoLocalize();
    });
  }

  void _handleAutoRelocalize(int mapId, IndoorLocalizeItemEntity best) {
    if (_step != _ArFlowStep.navigating) return;
    final prev = _lastConfirmedPoint;
    if (prev == null) return;
    final dist = _distance(prev.x, prev.y, best.x, best.y);
    if (dist < 1.5) return;

    _lastConfirmedPoint = IndoorPointDto(x: best.x, y: best.y);
    final destination = _selectedDestination;
    if (destination == null) return;

    ref.read(indoorArNotifierProvider.notifier).createRoute(
          IndoorRouteRequestDto(
            mapId: mapId,
            start: IndoorPointDto(x: best.x, y: best.y),
            destinationPoiId: destination.poiId,
            options: const IndoorRouteOptionsDto(
              waypointSpacingMeters: 3.0,
              turnAngleThresholdDeg: 35.0,
            ),
          ),
        );
  }

  double _distance(double ax, double ay, double bx, double by) {
    final dx = ax - bx;
    final dy = ay - by;
    return sqrt(dx * dx + dy * dy);
  }
}

enum _ArFlowStep {
  selectDestination,
  localizing,
  confirmLocation,
  navigating,
  arrived,
}

class _DestinationOption {
  const _DestinationOption({
    required this.poiId,
    required this.name,
    required this.category,
  });

  final int poiId;
  final String name;
  final String category;

  factory _DestinationOption.fromEntity(IndoorPoiEntity entity) {
    return _DestinationOption(
      poiId: entity.poiId,
      name: entity.name,
      category: entity.category,
    );
  }

  IconData get icon {
    switch (category) {
      case 'ROOM':
        return Icons.meeting_room_outlined;
      case 'LAB':
        return Icons.science_outlined;
      case 'OFFICE':
        return Icons.business_outlined;
      case 'TOILET':
        return Icons.wc_outlined;
      case 'SUPPORT_CENTER':
        return Icons.support_agent_outlined;
      case 'LOUNGE':
        return Icons.weekend_outlined;
      default:
        return Icons.place_outlined;
    }
  }

  Color get iconColor {
    switch (category) {
      case 'ROOM':
        return const Color(0xFF4A90D9);
      case 'LAB':
        return const Color(0xFF7B61FF);
      case 'OFFICE':
        return const Color(0xFF34A853);
      case 'TOILET':
        return const Color(0xFF00ACC1);
      case 'SUPPORT_CENTER':
        return const Color(0xFFFF8F00);
      case 'LOUNGE':
        return const Color(0xFFE91E63);
      default:
        return const Color(0xFF757575);
    }
  }
}

class _ExitButton extends StatelessWidget {
  const _ExitButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black.withValues(alpha: 0.7),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
      onPressed: onPressed,
      icon: const Icon(Icons.arrow_back, size: 18),
      label: const Text('나가기'),
    );
  }
}

class _AnchorResetButton extends StatelessWidget {
  const _AnchorResetButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black.withValues(alpha: 0.7),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      onPressed: onPressed,
      child: const Text('정렬 재설정'),
    );
  }
}

class _TrackingBadge extends StatelessWidget {
  const _TrackingBadge({required this.status});

  final String status;

  Color _colorForStatus(String value) {
    switch (value) {
      case 'TRACKING':
        return Colors.green;
      case 'PAUSED':
        return Colors.orange;
      case 'STOPPED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _colorForStatus(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(right: 6),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          Text(
            status,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
class _GuideBanner extends StatelessWidget {
  const _GuideBanner({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 64,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }
}

class _DestinationSelector extends StatelessWidget {
  const _DestinationSelector({
    required this.items,
    required this.isLoading,
    required this.onSelect,
  });

  final List<IndoorPoiEntity> items;
  final bool isLoading;
  final ValueChanged<_DestinationOption> onSelect;

  @override
  Widget build(BuildContext context) {
    final options = items.map(_DestinationOption.fromEntity).toList();
    final screenHeight = MediaQuery.of(context).size.height;
    final maxListHeight = screenHeight * 0.45;

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.navigation_outlined, size: 20, color: Color(0xFF4A90D9)),
                const SizedBox(width: 8),
                const Text(
                  '목적지를 선택하세요',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (options.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: Text(
                    '목적지 목록이 없습니다.',
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              )
            else
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxListHeight),
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: options.length,
                  separatorBuilder: (_, __) => const Divider(height: 1, indent: 44),
                  itemBuilder: (context, index) {
                    final item = options[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => onSelect(item),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                        child: Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: item.iconColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(item.icon, size: 18, color: item.iconColor),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item.name,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const Icon(Icons.chevron_right, size: 20, color: Color(0xFFBBBBBB)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ConfirmPanel extends StatelessWidget {
  const _ConfirmPanel({
    required this.currentLocationName,
    required this.selectedName,
    required this.onConfirm,
    required this.onRetry,
  });

  final String currentLocationName;
  final String selectedName;
  final VoidCallback onConfirm;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '현 위치가 맞나요?',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              '현재 위치: $currentLocationName',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              '목적지: $selectedName',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onRetry,
                    child: const Text('다시 인식'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    child: const Text('맞아요'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ManualLandmarkDialog extends StatelessWidget {
  const _ManualLandmarkDialog({required this.landmarks});

  final List<IndoorLandmarkEntity> landmarks;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('현재 위치 선택'),
      content: SizedBox(
        width: double.maxFinite,
        child: landmarks.isEmpty
            ? const Text('선택 가능한 위치가 없습니다.')
            : ListView.separated(
                shrinkWrap: true,
                itemCount: landmarks.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = landmarks[index];
                  return ListTile(
                    title: Text(item.canonicalText),
                    subtitle: item.aliases.isEmpty
                        ? null
                        : Text(item.aliases.take(3).join(', ')),
                    onTap: () => Navigator.of(context).pop(item),
                  );
                },
              ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
      ],
    );
  }
}

class _NavigationPanel extends StatelessWidget {
  const _NavigationPanel({
    required this.destinationName,
    required this.onArrived,
  });

  final String destinationName;
  final VoidCallback onArrived;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                '$destinationName 안내 중',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            TextButton(
              onPressed: onArrived,
              child: const Text('도착했어요'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArrivedPanel extends StatelessWidget {
  const _ArrivedPanel({required this.onExit});

  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF101820),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Text(
                '도착했습니다.',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: onExit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              child: const Text('나가기'),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmbiguousCandidatesDialog extends StatelessWidget {
  const _AmbiguousCandidatesDialog({required this.candidates});

  final List<IndoorLocalizeItemEntity> candidates;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('현재 위치를 선택하세요'),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: candidates.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final c = candidates[index];
            final scoreText =
                c.score == null ? '' : ' (score ${c.score!.toStringAsFixed(2)})';
            return ListTile(
              title: Text('${c.canonicalText}$scoreText'),
              subtitle: Text('x=${c.x.toStringAsFixed(1)}, y=${c.y.toStringAsFixed(1)}'),
              onTap: () => Navigator.of(context).pop(c),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
      ],
    );
  }
}
