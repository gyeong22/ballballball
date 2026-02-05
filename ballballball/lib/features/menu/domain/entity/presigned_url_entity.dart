/// Presigned URL 엔티티 (미디어 업로드용)
class PresignedUrlEntity {
  final String? key;
  final String? uploadUrl;
  final int? expiresInSeconds;

  const PresignedUrlEntity({
    this.key,
    this.uploadUrl,
    this.expiresInSeconds,
  });
}
