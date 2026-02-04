import 'dart:io';
import 'dart:typed_data';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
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

  Future<OcrResultDto?> captureAndRecognize() async {
    final picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked == null) return null;

    final inputImage = InputImage.fromFilePath(picked.path);
    final recognized = await _recognizer.processImage(inputImage);

    final lines = <OcrLineDto>[];
    for (final block in recognized.blocks) {
      for (final line in block.lines) {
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
          ),
        );
      }
    }

    return OcrResultDto(
      rawText: recognized.text,
      lines: lines,
    );
  }

  Future<OcrResultDto?> recognizeFromBytes(Uint8List bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File(
        '${dir.path}/ocr_snapshot_${DateTime.now().millisecondsSinceEpoch}.png');
    await file.writeAsBytes(bytes);

    try {
      final inputImage = InputImage.fromFilePath(file.path);
      final recognized = await _recognizer.processImage(inputImage);

      final lines = <OcrLineDto>[];
      for (final block in recognized.blocks) {
        for (final line in block.lines) {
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
            ),
          );
        }
      }

      return OcrResultDto(
        rawText: recognized.text,
        lines: lines,
      );
    } finally {
      if (await file.exists()) {
        await file.delete();
      }
    }
  }

  Future<void> dispose() async {
    await _recognizer.close();
  }
}
