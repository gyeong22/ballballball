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

  @override
  void initState() {
    super.initState();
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
            return;
          }

          if (localize == null) {
            return;
          }

          if (localize.status == 'SUCCESS' && localize.best != null) {
            setState(() => _step = _ArFlowStep.confirmLocation);
          } else {
            setState(() => _step = _ArFlowStep.localizing);
          }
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
          const _GuideBanner(
            text: '가까운 표지판을 카메라에 보여주세요.',
          ),
        if (_step == _ArFlowStep.confirmLocation)
          _ConfirmPanel(
            selectedName: _selectedDestination?.name ?? '선택한 목적지',
            onConfirm: () => _onConfirmLocation(mapId),
            onRetry: _onRetryLocalize,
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
      showPlanes: true,
      showWorldOrigin: false,
      handleTaps: false,
    );
    _objectManager?.onInitialize();

    if (_step == _ArFlowStep.localizing) {
      _runAutoLocalize();
    }
  }

  void _runAutoLocalize() {
    if (_requested) return;
    _requested = true;

    final state = ref.read(indoorArNotifierProvider);
    final mapId = state.maybeMap(
      loaded: (s) => s.mapId,
      orElse: () => null,
    ) ?? widget.mapId ?? 1;

    final ocrText = widget.debugOcrText ?? '301호';
    final ocrResult = OcrResultDto(
      rawText: ocrText,
      lines: [
        OcrLineDto(
          text: ocrText,
          confidence: 1.0,
        ),
      ],
    );

    ref.read(indoorArNotifierProvider.notifier).localize(
          IndoorLocalizeRequestDto(
            mapId: mapId,
            ocrResult: ocrResult,
          ),
        );
  }

  void _onDestinationSelected(_DestinationOption option) {
    setState(() {
      _selectedDestination = option;
      _step = _ArFlowStep.localizing;
      _requested = false;
      _arrived = false;
    });
    _runAutoLocalize();
  }

  void _onRetryLocalize() {
    setState(() {
      _step = _ArFlowStep.localizing;
      _requested = false;
    });
    _runAutoLocalize();
  }

  void _onConfirmLocation(int mapId) {
    final destination = _selectedDestination;
    if (destination == null) return;

    final state = ref.read(indoorArNotifierProvider);
    final localize = state.mapOrNull(loaded: (s) => s.localize);
    final best = localize?.best;
    if (best == null) return;

    ref.read(indoorArNotifierProvider.notifier).createRoute(
          IndoorRouteRequestDto(
            mapId: mapId,
            start: IndoorPointDto(x: best.x, y: best.y),
            destinationPoiId: destination.poiId,
          ),
        );

    setState(() => _step = _ArFlowStep.navigating);
  }

  void _onArrived() {
    setState(() {
      _arrived = true;
      _step = _ArFlowStep.arrived;
    });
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
    required this.selectedName,
    required this.onConfirm,
    required this.onRetry,
  });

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
