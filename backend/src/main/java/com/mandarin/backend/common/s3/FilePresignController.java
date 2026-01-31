package com.mandarin.backend.common.s3;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.common.s3.dto.PresignGetResponse;
import com.mandarin.backend.common.s3.dto.PresignPutRequest;
import com.mandarin.backend.common.s3.dto.PresignPutResponse;
import com.mandarin.backend.security.principal.UserPrincipal;
import jakarta.validation.Valid;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/files")
public class FilePresignController {

    private final S3PresignService s3PresignService;

    public FilePresignController(S3PresignService s3PresignService) {
        this.s3PresignService = s3PresignService;
    }

    // 업로드 URL 발급
    @PostMapping("/presign-put")
    public ApiResponse<PresignPutResponse> presignPut(
            @AuthenticationPrincipal UserPrincipal principal,
            @RequestBody @Valid PresignPutRequest req
    ) {
        Long userId = principal.getUserId();
        return ApiResponse.success(s3PresignService.presignPut(userId, req));
    }

    // 조회 URL 발급
    @GetMapping("/presign-get")
    public ApiResponse<PresignGetResponse> presignGet(@RequestParam String key) {
        return ApiResponse.success(s3PresignService.presignGet(key));
    }
}
