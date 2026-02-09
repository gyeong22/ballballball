import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/data_source/ticket_verification_data_source.dart';
import '../../data/dto/ocr_line_dto.dart';
import '../../data/dto/ocr_result_dto.dart';
import '../../data/dto/ticket_verification_dto.dart';

/// OCR 상태
enum OcrStatus {
  initial,
  cameraInitializing,
  ready,
  processing,
  submitting,
  success,
  error,
}

/// OCR 상태 클래스
class OcrState {
  final OcrStatus status;
  final String recognizedText;
  final List<OcrLineDto> recognizedLines;
  final String? errorMessage;
  final CameraController? cameraController;
  final bool isFlashOn;
  final TicketVerificationResultDto? verificationResult;

  const OcrState({
    this.status = OcrStatus.initial,
    this.recognizedText = '',
    this.recognizedLines = const [],
    this.errorMessage,
    this.cameraController,
    this.isFlashOn = false,
    this.verificationResult,
  });

  OcrState copyWith({
    OcrStatus? status,
    String? recognizedText,
    List<OcrLineDto>? recognizedLines,
    String? errorMessage,
    CameraController? cameraController,
    bool? isFlashOn,
    TicketVerificationResultDto? verificationResult,
  }) {
    return OcrState(
      status: status ?? this.status,
      recognizedText: recognizedText ?? this.recognizedText,
      recognizedLines: recognizedLines ?? this.recognizedLines,
      errorMessage: errorMessage,
      cameraController: cameraController ?? this.cameraController,
      isFlashOn: isFlashOn ?? this.isFlashOn,
      verificationResult: verificationResult ?? this.verificationResult,
    );
  }

  bool get isReady => status == OcrStatus.ready;
  bool get isProcessing => status == OcrStatus.processing || status == OcrStatus.submitting;
  bool get hasResult => recognizedText.isNotEmpty;
}

/// OCR Provider
class OcrNotifier extends StateNotifier<OcrState> {
  final TicketVerificationDataSource _dataSource;

  OcrNotifier(this._dataSource) : super(const OcrState());

  final TextRecognizer _textRecognizer =
  TextRecognizer(script: TextRecognitionScript.korean);
  final ImagePicker _imagePicker = ImagePicker();

  /// 카메라 초기화
  Future<void> initializeCamera() async {
    state = state.copyWith(status: OcrStatus.cameraInitializing);

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        state = state.copyWith(
          status: OcrStatus.error,
          errorMessage: '사용 가능한 카메라가 없습니다',
        );
        return;
      }

      final controller = CameraController(
        cameras[0],
        ResolutionPreset.high,
        enableAudio: false,
      );

      await controller.initialize();

      state = state.copyWith(
        status: OcrStatus.ready,
        cameraController: controller,
      );
    } catch (e) {
      debugPrint('카메라 초기화 오류: $e');
      state = state.copyWith(
        status: OcrStatus.error,
        errorMessage: '카메라를 초기화할 수 없습니다',
      );
    }
  }

  /// 사진 촬영 후 텍스트 인식
  Future<void> captureAndRecognize() async {
    final controller = state.cameraController;
    if (controller == null || !controller.value.isInitialized) return;

    state = state.copyWith(status: OcrStatus.processing);

    try {
      final XFile photo = await controller.takePicture();
      await _processImage(File(photo.path));
    } catch (e) {
      debugPrint('사진 촬영 오류: $e');
      state = state.copyWith(
        status: OcrStatus.error,
        errorMessage: '사진 촬영에 실패했습니다',
      );
    }
  }

  /// 갤러리에서 이미지 선택 후 텍스트 인식
  Future<void> pickFromGallery() async {
    state = state.copyWith(status: OcrStatus.processing);

    try {
      final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        await _processImage(File(image.path));
      } else {
        state = state.copyWith(status: OcrStatus.ready);
      }
    } catch (e) {
      debugPrint('갤러리 선택 오류: $e');
      state = state.copyWith(
        status: OcrStatus.error,
        errorMessage: '이미지 선택에 실패했습니다',
      );
    }
  }

  /// 이미지에서 텍스트 인식 (ML Kit)
  Future<void> _processImage(File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);
      final recognizedText = await _textRecognizer.processImage(inputImage);

      if (recognizedText.text.isEmpty) {
        state = state.copyWith(
          status: OcrStatus.error,
          errorMessage: '인식된 텍스트가 없습니다',
        );
        return;
      }

      // ML Kit 결과를 OcrLineDto로 변환
      final lines = _convertToOcrLines(recognizedText);

      state = state.copyWith(
        status: OcrStatus.success,
        recognizedText: recognizedText.text,
        recognizedLines: lines,
      );
    } catch (e) {
      debugPrint('텍스트 인식 오류: $e');
      state = state.copyWith(
        status: OcrStatus.error,
        errorMessage: '텍스트 인식에 실패했습니다',
      );
    }
  }

  /// ML Kit RecognizedText를 OcrLineDto 리스트로 변환
  List<OcrLineDto> _convertToOcrLines(RecognizedText recognizedText) {
    final lines = <OcrLineDto>[];

    for (final block in recognizedText.blocks) {
      for (final line in block.lines) {
        final boundingBox = line.boundingBox;
        lines.add(OcrLineDto(
          text: line.text,
          bbox: BoundingBoxDto(
            x: boundingBox.left.toInt(),
            y: boundingBox.top.toInt(),
            width: boundingBox.width.toInt(),
            height: boundingBox.height.toInt(),
          ),
          confidence: line.confidence,
        ));
      }
    }

    return lines;
  }

  /// 백엔드에 OCR 결과 제출 및 티켓 검증
  Future<void> submitToBackend(String imageUrl) async {
    if (state.recognizedText.isEmpty) return;

    state = state.copyWith(status: OcrStatus.submitting);

    try {
      // 1. 검증 시작
      final createResult = await _dataSource.startVerification(imageUrl);

      // 2. OCR 결과 제출
      final ocrResult = OcrResultDto(
        rawText: state.recognizedText,
        lines: state.recognizedLines,
      );

      final verificationResult = await _dataSource.submitOcrResult(
        createResult.verificationId,
        ocrResult,
      );

      state = state.copyWith(
        status: OcrStatus.success,
        verificationResult: verificationResult,
      );
    } catch (e) {
      debugPrint('백엔드 제출 오류: $e');
      state = state.copyWith(
        status: OcrStatus.error,
        errorMessage: '티켓 검증에 실패했습니다',
      );
    }
  }

  /// 플래시 토글
  Future<void> toggleFlash() async {
    final controller = state.cameraController;
    if (controller == null) return;

    try {
      final newMode = state.isFlashOn ? FlashMode.off : FlashMode.torch;
      await controller.setFlashMode(newMode);
      state = state.copyWith(isFlashOn: !state.isFlashOn);
    } catch (e) {
      debugPrint('플래시 토글 오류: $e');
    }
  }

  /// 상태 초기화 (다시 촬영)
  Future<void> reset() async {
    // 카메라 프리뷰 재개 (takePicture 후 멈출 수 있음)
    try {
      await state.cameraController?.resumePreview();
    } catch (e) {
      debugPrint('카메라 프리뷰 재개 오류: $e');
    }

    state = state.copyWith(
      status: OcrStatus.ready,
      recognizedText: '',
      recognizedLines: [],
      errorMessage: null,
      verificationResult: null,
    );
  }

  @override
  void dispose() {
    state.cameraController?.dispose();
    _textRecognizer.close();
    super.dispose();
  }
}

/// OCR Provider
final ocrNotifierProvider = StateNotifierProvider.autoDispose<OcrNotifier, OcrState>((ref) {
  final dataSource = ref.watch(ticketVerificationDataSourceProvider);
  return OcrNotifier(dataSource);
});
