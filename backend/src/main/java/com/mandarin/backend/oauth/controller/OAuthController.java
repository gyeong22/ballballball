//// APP
//
//package com.mandarin.backend.oauth.controller;
//
//import com.mandarin.backend.auth.dto.TokenResponse;
//import com.mandarin.backend.common.response.ApiResponse;
//import com.mandarin.backend.oauth.dto.OAuthLoginUrlResponse;
//import com.mandarin.backend.oauth.service.OAuthService;
//import lombok.extern.slf4j.Slf4j;
//import org.springframework.http.HttpHeaders;
//import org.springframework.http.HttpStatus;
//import org.springframework.http.ResponseEntity;
//import org.springframework.web.bind.annotation.GetMapping;
//import org.springframework.web.bind.annotation.RequestMapping;
//import org.springframework.web.bind.annotation.RequestParam;
//import org.springframework.web.bind.annotation.RestController;
//
//import java.net.URI;
//import java.net.URLEncoder;
//import java.nio.charset.StandardCharsets;
//
//@RestController
//@RequestMapping("/api/v1/oauth/naver")
//@Slf4j
//public class OAuthController {
//    private final OAuthService oAuthService;
//    public OAuthController(OAuthService oAuthService) {
//        this.oAuthService = oAuthService;
//    }
//
//    @GetMapping("/login-url")
//    public ApiResponse<OAuthLoginUrlResponse> getLoginUrl() {
//        String url = oAuthService.createNaverLoginUrl();
//        return ApiResponse.success(new OAuthLoginUrlResponse(url));
//    }
//
//    @GetMapping("/callback")
//    public ResponseEntity<Void> callback(@RequestParam String code,
//                                         @RequestParam String state) {
//        log.info("[NAVER CALLBACK] code={}, state={}", code, state);
//        TokenResponse tokenResponse = oAuthService.loginWithNaver(code, state);
//
//        String deepLink = "ballballball://auth/naver/callback"
//                + "?accessToken=" + enc(tokenResponse.getAccessToken())
//                + "&refreshToken=" + enc(tokenResponse.getRefreshToken())
//                + "&userId=" + tokenResponse.getUserId()
//                + "&role=" + enc(tokenResponse.getRole())
//                + "&isNewUser=" + tokenResponse.isNewUser()
//                + "&signupCompleted=" + tokenResponse.isSignupCompleted();
//
//        HttpHeaders headers = new HttpHeaders();
//        headers.setLocation(URI.create(deepLink));
//
//        return new ResponseEntity<>(headers, HttpStatus.FOUND); // 302
//    }
//
//    private String enc(String v) {
//        return URLEncoder.encode(v, StandardCharsets.UTF_8);
//    }
//}
/// ///////////////////////////////////////////////////////////////// //////////////////////////////////////////////////////////////
/// ///////////////////////////////////////////////////////////////// //////////////////////////////////////////////////////////////
/// ///////////////////////////////////////////////////////////////// //////////////////////////////////////////////////////////////
// WEB

package com.mandarin.backend.oauth.controller;

import com.mandarin.backend.auth.dto.TokenResponse;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.oauth.dto.OAuthLoginUrlResponse;
import com.mandarin.backend.oauth.service.OAuthService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/oauth/naver")
public class OAuthController {
    private final OAuthService oAuthService;
    public OAuthController(OAuthService oAuthService) {
        this.oAuthService = oAuthService;
    }

    @GetMapping("/login-url")
    public ApiResponse<OAuthLoginUrlResponse> getLoginUrl() {
        String url = oAuthService.createNaverLoginUrl();
        return ApiResponse.success(new OAuthLoginUrlResponse(url));
    }

    @GetMapping("/callback")
    public ApiResponse<TokenResponse> callback(@RequestParam String code, @RequestParam String state){
        TokenResponse tokenResponse = oAuthService.loginWithNaver(code, state);
        return ApiResponse.success("네이버 로그인 성공", tokenResponse);
    }
}
