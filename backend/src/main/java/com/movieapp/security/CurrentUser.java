package com.movieapp.security;

import org.springframework.security.oauth2.jwt.Jwt;

import java.util.List;

/** Helpers to read the logged-in user from their token in a controller. */
public final class CurrentUser {

    private CurrentUser() {
    }

    public static Long id(Jwt jwt) {
        return Long.valueOf(jwt.getSubject());
    }

    public static boolean isAdmin(Jwt jwt) {
        List<String> roles = jwt.getClaimAsStringList("roles");
        return roles != null && roles.contains("ADMIN");
    }
}
