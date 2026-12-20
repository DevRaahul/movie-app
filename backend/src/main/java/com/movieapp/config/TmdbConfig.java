package com.movieapp.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpHeaders;
import org.springframework.web.client.RestClient;

/** Creates a ready-to-use HTTP client for TMDB, with the token attached to every request. */
@Configuration
public class TmdbConfig {

    @Bean
    public RestClient tmdbRestClient(
            RestClient.Builder builder,
            @Value("${tmdb.base-url}") String baseUrl,
            @Value("${tmdb.token}") String token) {
        return builder
                .baseUrl(baseUrl)
                .defaultHeader(HttpHeaders.AUTHORIZATION, "Bearer " + token)
                .build();
    }
}
