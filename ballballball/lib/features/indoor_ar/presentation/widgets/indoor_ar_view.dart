import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ar_flutter_plugin_plus/widgets/ar_view.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin_plus/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin_plus/datatypes/config_planedetection.dart';
import '../../data/dto/indoor_localize_request_dto.dart';
import '../provider/indoor_ar_provider.dart';

class IndoorArView extends ConsumerStatefulWidget {
  const IndoorArView({
    super.key,
    this.debugOcrText,
    this.debugDestinationPoiId,
  });

  final String? debugOcrText;
  final int? debugDestinationPoiId;

  @override
  ConsumerState<IndoorArView> createState() => _IndoorArViewState();
}

class _IndoorArViewState extends ConsumerState<IndoorArView> {
  ARSessionManager? _sessionManager;
  ARObjectManager? _objectManager;
  ARAnchorManager? _anchorManager;
  ARLocationManager? _locationManager;
  bool _requested = false;

  @override
  void dispose() {
    _sessionManager?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ARView(
          onARViewCreated: _onARViewCreated,
          planeDetectionConfig: PlaneDetectionConfig.horizontalAndVertical,
        ),
        Positioned(
          top: 24,
          left: 16,
          right: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.65),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              '가까운 표지판을 카메라에 보여주세요.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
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

    _runAutoLocalize();
  }

  void _runAutoLocalize() {
    if (_requested) return;
    _requested = true;

    final ocrText = widget.debugOcrText ?? '301호';
    final destinationPoiId = widget.debugDestinationPoiId ?? 101;

    final ocrResult = OcrResultDto(
      rawText: ocrText,
      lines: [
        OcrLineDto(
          text: ocrText,
          confidence: 1.0,
        ),
      ],
    );

    ref.read(indoorArNotifierProvider.notifier).localizeAndRoute(
          ocrResult: ocrResult,
          destinationPoiId: destinationPoiId,
        );
  }
}
