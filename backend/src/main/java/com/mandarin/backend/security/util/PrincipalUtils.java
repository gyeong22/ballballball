package com.mandarin.backend.security.util;

import com.mandarin.backend.security.principal.UserPrincipal;
import org.springframework.security.core.Authentication;

import java.security.Principal;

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
