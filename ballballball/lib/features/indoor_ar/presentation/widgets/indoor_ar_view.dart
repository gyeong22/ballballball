import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ar_flutter_plugin_plus/widgets/ar_view.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin_plus/datatypes/config_planedetection.dart';
import '../../data/dto/indoor_localize_request_dto.dart';
import '../../data/dto/indoor_route_request_dto.dart';
import '../../domain/entity/indoor_poi_entity.dart';
import '../../domain/entity/indoor_localize_entity.dart';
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

class _IndoorArViewState extends ConsumerState<IndoorArView> {
  ARSessionManager? _sessionManager;
  ARObjectManager? _objectManager;
  ARAnchorManager? _anchorManager;
  ARLocationManager? _locationManager;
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
  late final IndoorOcrService _ocrService;
  bool _ambiguousDialogOpen = false;
  String? _lastAmbiguousKey;

  @override
  void initState() {
    super.initState();
    _ocrService = IndoorOcrService();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_step == _ArFlowStep.selectDestination) {
        ref.read(indoorArNotifierProvider.notifier).fetchPois(
              mapId: widget.mapId ?? 1,
            );
      }
    });
  }

  @override
  void dispose() {
    _localizeTimer?.cancel();
    _ocrService.dispose();
    _sessionManager?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(indoorArNotifierProvider);
    final pois = state.maybeMap(
      loaded: (s) => s.pois,
      orElse: () => const <IndoorPoiEntity>[],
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
            _localizeInFlight = false;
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
        ARView(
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
        if (_step == _ArFlowStep.selectDestination)
          _DestinationSelector(
            items: pois,
            isLoading: isLoading,
            onSelect: _onDestinationSelected,
          ),
        if (_step == _ArFlowStep.localizing)
          _GuideBanner(
            text: '가까운 표지판을 카메라에 보여주세요.',
            onManualInput: () => _openManualInput(pois),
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
            onManualInput: () => _openManualInput(pois),
          ),
        if (_step == _ArFlowStep.navigating)
          _NavigationPanel(
            destinationName: _selectedDestination?.name ?? '목적지',
            onArrived: _onArrived,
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

    if (_step == _ArFlowStep.localizing) {
      _runAutoLocalize(forceCapture: true);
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
      ocrResult = await _captureOcrFromAr();
      if (_isEmptyOcr(ocrResult)) {
        ocrResult = await _ocrService.captureAndRecognize();
      }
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

  Future<void> _openManualInput(List<IndoorPoiEntity> pois) async {
    final result = await showDialog<IndoorPoiEntity>(
      context: context,
      builder: (context) => _ManualLocationDialog(pois: pois),
    );
    if (result == null) return;

    setState(() {
      _manualStart = IndoorPointDto(x: result.x, y: result.y);
      _manualStartLabel = result.name;
      _step = _ArFlowStep.confirmLocation;
    });
  }

  void _startLocalizePolling() {
    _localizeTimer?.cancel();
    _localizeTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_step == _ArFlowStep.arrived ||
          _step == _ArFlowStep.selectDestination) {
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
  });

  final int poiId;
  final String name;

  factory _DestinationOption.fromEntity(IndoorPoiEntity entity) {
    return _DestinationOption(
      poiId: entity.poiId,
      name: entity.name,
    );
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

class _GuideBanner extends StatelessWidget {
  const _GuideBanner({required this.text, required this.onManualInput});

  final String text;
  final VoidCallback onManualInput;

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
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: onManualInput,
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              child: const Text('직접 입력'),
            ),
          ],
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
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
            const Text(
              '목적지를 선택하세요',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            if (isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (options.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  '목적지 목록이 없습니다.',
                  style: TextStyle(color: Colors.black54),
                ),
              )
            else
              ...options.map(
                (item) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(item.name),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => onSelect(item),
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
    required this.onManualInput,
  });

  final String currentLocationName;
  final String selectedName;
  final VoidCallback onConfirm;
  final VoidCallback onRetry;
  final VoidCallback onManualInput;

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
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: onManualInput,
                child: const Text('현재 위치 직접 입력'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ManualLocationDialog extends StatelessWidget {
  const _ManualLocationDialog({required this.pois});

  final List<IndoorPoiEntity> pois;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('현재 위치 선택'),
      content: SizedBox(
        width: double.maxFinite,
        child: pois.isEmpty
            ? const Text('선택 가능한 위치가 없습니다.')
            : ListView.separated(
                shrinkWrap: true,
                itemCount: pois.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = pois[index];
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text(item.category),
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
