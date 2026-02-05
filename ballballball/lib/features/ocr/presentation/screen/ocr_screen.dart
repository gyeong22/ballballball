import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../data/dto/ticket_verification_dto.dart';
import '../provider/ocr_provider.dart';
import '../widgets/ocr_action_buttons.dart';
import '../widgets/ocr_result_bottom_sheet.dart';
import '../widgets/processing_overlay.dart';
import '../widgets/scan_overlay.dart';
import '../widgets/verification_result_dialog.dart';

/// OCR 텍스트 인식 화면
class OcrScreen extends ConsumerStatefulWidget {
  const OcrScreen({super.key});

  @override
  ConsumerState<OcrScreen> createState() => _OcrScreenState();
}

class _OcrScreenState extends ConsumerState<OcrScreen> {
  bool _isBottomSheetOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(ocrNotifierProvider.notifier).initializeCamera();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ocrNotifierProvider);

    // 상태 변화 감지
    ref.listen<OcrState>(ocrNotifierProvider, (prev, next) {
      // 인식 성공 시 바텀시트 표시
      if (prev?.status != OcrStatus.success &&
          next.status == OcrStatus.success &&
          next.recognizedText.isNotEmpty &&
          next.verificationResult == null &&
          !_isBottomSheetOpen) {
        _showResultBottomSheet();
      }

      // 에러 발생 시
      if (next.status == OcrStatus.error && next.errorMessage != null) {
        _showErrorSnackBar(next.errorMessage!);
        if (!_isBottomSheetOpen) {
          ref.read(ocrNotifierProvider.notifier).reset();
        }
      }

      // 검증 완료 시
      if (next.verificationResult != null && prev?.verificationResult == null) {
        Navigator.of(context).pop(); // 바텀시트 닫기
        _showVerificationResult(next.verificationResult!);
      }
    });

    return Scaffold(
      backgroundColor: AppColorStyles.black,
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          _buildCameraPreview(state),
          if (state.isReady) const ScanOverlay(),
          if (state.isReady) _buildGuideText(),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: OcrActionButtons(
              onGalleryTap: () => ref.read(ocrNotifierProvider.notifier).pickFromGallery(),
              onCaptureTap: () => ref.read(ocrNotifierProvider.notifier).captureAndRecognize(),
              onFlashTap: () => ref.read(ocrNotifierProvider.notifier).toggleFlash(),
              isFlashOn: state.isFlashOn,
              isEnabled: state.isReady,
            ),
          ),
          if (state.status == OcrStatus.processing)
            const Positioned.fill(child: ProcessingOverlay()),
        ],
      ),
    );
  }

  void _showResultBottomSheet() {
    _isBottomSheetOpen = true;

    showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Consumer(
        builder: (context, ref, _) {
          final currentState = ref.watch(ocrNotifierProvider);
          return OcrResultBottomSheet(
            recognizedText: currentState.recognizedText,
            isSubmitting: currentState.status == OcrStatus.submitting,
            onSubmit: () => _submitToBackend(),
          );
        },
      ),
    ).then((result) {
      _isBottomSheetOpen = false;
      if (result != true) {
        ref.read(ocrNotifierProvider.notifier).reset();
      }
    });
  }

  void _submitToBackend() {
    // TODO: 실제 이미지 URL로 교체 필요 (이미지 업로드 후 URL 획득)
    const imageUrl = 'temp://local-image';
    ref.read(ocrNotifierProvider.notifier).submitToBackend(imageUrl);
  }

  void _showVerificationResult(TicketVerificationResultDto verificationResult) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => VerificationResultDialog(
        result: verificationResult,
        onConfirm: () {
          Navigator.of(context).pop(); // 다이얼로그 닫기
          Navigator.of(context).pop(); // OCR 화면 닫기
        },
        onRetry: () {
          Navigator.of(context).pop(); // 다이얼로그 닫기
          ref.read(ocrNotifierProvider.notifier).reset();
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back_ios, color: AppColorStyles.white),
      ),
      title: const Text(
        '티켓 인식',
        style: TextStyle(
          color: AppColorStyles.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildCameraPreview(OcrState state) {
    if (state.cameraController == null ||
        state.status == OcrStatus.cameraInitializing ||
        state.status == OcrStatus.initial) {
      return const Center(
        child: CircularProgressIndicator(color: AppColorStyles.white),
      );
    }

    return Positioned.fill(
      child: CameraPreview(state.cameraController!),
    );
  }

  Widget _buildGuideText() {
    return Positioned(
      top: 40,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: AppColorStyles.black.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '티켓을 프레임 안에 맞춰주세요',
            style: TextStyle(
              color: AppColorStyles.white,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColorStyles.warning,
      ),
    );
  }
}
