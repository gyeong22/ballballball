package com.mandarin.backend.oauth.dto;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class NaverProfileResponse {
    private String resultcode;
    private String message;
    private Response response;

    @Getter
    @Setter
    public static class Response {
        private String id; // 소셜 제공 id (provider_user_id)
        private String email;
        private String nickname;
        private String name;
        private String profile_image;
    }
}
