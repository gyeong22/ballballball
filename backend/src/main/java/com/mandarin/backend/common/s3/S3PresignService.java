package com.mandarin.backend.common.s3;

import com.mandarin.backend.common.s3.dto.PresignPutRequest;
import com.mandarin.backend.common.s3.dto.PresignPutResponse;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import software.amazon.awssdk.services.s3.model.PutObjectRequest;
import software.amazon.awssdk.services.s3.presigner.S3Presigner;
import software.amazon.awssdk.services.s3.presigner.model.PresignedPutObjectRequest;
import software.amazon.awssdk.services.s3.presigner.model.PutObjectPresignRequest;

import java.time.Duration;
import java.util.UUID;

@Service
public class S3PresignService {

    private final S3Presigner presigner;
    private final String bucket;

    public S3PresignService(S3Presigner presigner,
                            @Value("${cloud.aws.s3.bucket}") String bucket) {
        this.presigner = presigner;
        this.bucket = bucket;
    }

    // 업로드(PUT) presigned URL 생성
    public PresignPutResponse presignPut(Long userId, PresignPutRequest req) {
        // 예: profile/1/uuid.png
        String ext = contentTypeToExt(req.contentType());
        String key = "ball3/" + req.folder() + "/" + userId + "/" + UUID.randomUUID() + ext;

        PutObjectRequest putObjectRequest = PutObjectRequest.builder()
                .bucket(bucket)
                .key(key)
                .contentType(req.contentType())
                .build();

        Duration expires = Duration.ofMinutes(10);

        PutObjectPresignRequest presignRequest = PutObjectPresignRequest.builder()
                .signatureDuration(expires)
                .putObjectRequest(putObjectRequest)
                .build();

        PresignedPutObjectRequest presigned = presigner.presignPutObject(presignRequest);

        return new PresignPutResponse(key, presigned.url().toString(), expires.toSeconds());
    }

    private String contentTypeToExt(String contentType) {
        return switch (contentType) {
            case "image/jpeg" -> ".jpg";
            case "image/jpg" -> ".jpg";
            case "image/png" -> ".png";
            case "image/webp" -> ".webp";
            default -> ""; // 필요하면 더 추가
        };
    }
}
