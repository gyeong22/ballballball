package com.mandarin.backend.security.util;

import com.mandarin.backend.security.principal.UserPrincipal;
import org.springframework.security.core.Authentication;

import java.security.Principal;

/**
 * - 웹소켓 컨트롤러처럼 @AuthenticationPrincipal을 바로 못 쓰는 곳에서 Principal만 받을 때
 * - Principal이 반드시 인증된 유저여야 하는 상황에서 안전하게 꺼내고 싶을 때
 */
public class PrincipalUtils {

    private PrincipalUtils() {}

    public static UserPrincipal requireUserPrincipal(Principal principal) {
        if (!(principal instanceof Authentication authentication)) {
            throw new IllegalArgumentException("Unauthenticated");
        }
        Object p = authentication.getPrincipal();
        if (!(p instanceof UserPrincipal userPrincipal)) {
            throw new IllegalArgumentException("Invalid principal");
        }
        return userPrincipal;
    }
}
