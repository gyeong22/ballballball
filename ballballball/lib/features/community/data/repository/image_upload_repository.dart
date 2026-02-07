import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/dio_provider.dart';

part 'image_upload_repository.g.dart';

class ImageUploadRepository {
  final Dio _dio;

  const ImageUploadRepository(this._dio);

  /// S3에 이미지 업로드 후 Key 반환
  Future<String> uploadImage(
    XFile image, {
    String folder = 'post',
  }) async {
    final bytes = await image.readAsBytes();
    final mimeType = image.mimeType ?? 'image/jpeg';

    // 1. Presigned URL 발급
    final presignResponse = await _dio.post(
      '/api/v1/files/presign-put',
      data: {
        'contentType': mimeType,
        'folder': folder,
      },
    );

    final presignData = presignResponse.data['data'];
    final String key = presignData['key'];
    final String uploadUrl = presignData['uploadUrl'];

    // 2. S3에 직접 업로드
    final uploadDio = Dio();
    await uploadDio.put(
      uploadUrl,
      data: Stream.fromIterable([bytes]),
      options: Options(
        headers: {
          'Content-Type': mimeType,
          'Content-Length': bytes.length,
        },
      ),
    );

    return key;
  }
}

@riverpod
ImageUploadRepository imageUploadRepository(ImageUploadRepositoryRef ref) {
  return ImageUploadRepository(ref.watch(dioProvider));
}
