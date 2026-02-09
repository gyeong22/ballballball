import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../../data/dto/indoor_localize_request_dto.dart';

class IndoorOcrService {
  IndoorOcrService({
    ImagePicker? picker,
    TextRecognizer? recognizer,
  })  : _picker = picker ?? ImagePicker(),
        _recognizer = recognizer ??
            TextRecognizer(script: TextRecognitionScript.korean);

  final ImagePicker _picker;
  final TextRecognizer _recognizer;
  final bool _saveSnapshots = true;

  Future<OcrResultDto?> captureAndRecognize() async {
    final picked = await _picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.rear,
    );
    if (picked == null) return null;

    debugPrint('[IndoorOCR] camera image: ${picked.path}');
    final inputImage = InputImage.fromFilePath(picked.path);
    final recognized = await _recognizer.processImage(inputImage);
    debugPrint('[IndoorOCR] rawText len=${recognized.text.length} '
        'lines=${recognized.blocks.fold<int>(0, (acc, b) => acc + b.lines.length)}');

    if (recognized.text.trim().isEmpty) {
      return null;
    }

    final lines = <OcrLineDto>[];
    for (final block in recognized.blocks) {
      for (final line in block.lines) {
        if (!_isUsableLine(line)) continue;
        final rect = line.boundingBox;
        lines.add(
          OcrLineDto(
            text: line.text,
            bbox: rect == null
                ? null
                : OcrBoundingBoxDto(
                    x: rect.left.round(),
                    y: rect.top.round(),
                    width: rect.width.round(),
                    height: rect.height.round(),
                  ),
            confidence: line.confidence,
          ),
        );
      }
    }

    final filteredRaw = lines.map((e) => e.text).join('\n').trim();
    return OcrResultDto(
      rawText: filteredRaw.isEmpty ? recognized.text : filteredRaw,
      lines: lines,
    );
  }

  Future<OcrResultDto?> recognizeFromBytes(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File(
        '${dir.path}/ocr_snapshot_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(bytes);
    debugPrint('[IndoorOCR] AR snapshot saved: ${file.path}');

    try {
      final inputImage = InputImage.fromFilePath(file.path);
      final recognized = await _recognizer.processImage(inputImage);
      debugPrint('[IndoorOCR] rawText len=${recognized.text.length} '
          'lines=${recognized.blocks.fold<int>(0, (acc, b) => acc + b.lines.length)}');

      if (recognized.text.trim().isEmpty) {
        return null;
      }

      final lines = <OcrLineDto>[];
      for (final block in recognized.blocks) {
        for (final line in block.lines) {
          if (!_isUsableLine(line)) continue;
          final rect = line.boundingBox;
          lines.add(
            OcrLineDto(
              text: line.text,
              bbox: rect == null
                  ? null
                  : OcrBoundingBoxDto(
                      x: rect.left.round(),
                      y: rect.top.round(),
                      width: rect.width.round(),
                      height: rect.height.round(),
                    ),
              confidence: line.confidence,
            ),
          );
        }
      }

      final filteredRaw = lines.map((e) => e.text).join('\n').trim();
      return OcrResultDto(
        rawText: filteredRaw.isEmpty ? recognized.text : filteredRaw,
        lines: lines,
      );
    } finally {
      if (!_saveSnapshots && await file.exists()) {
        await file.delete();
      }
    }
  }

  bool _isUsableLine(TextLine line) {
    final text = line.text.trim();
    if (text.length < 2) return false;
    final confidence = line.confidence;
    if (confidence != null && confidence < 0.6) return false;
    return true;
  }

  Future<void> dispose() async {
    await _recognizer.close();
  }
}
