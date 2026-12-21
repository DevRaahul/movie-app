package com.movieapp.config;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * API docs at http://localhost:8080/swagger-ui.html
 * Click "Authorize" and paste a token from /api/auth/login to try protected endpoints.
 */
@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI movieAppOpenApi() {
        return new OpenAPI()
                .info(new Info().title("Movie App API").version("1.0")
                        .description("Movies, genres, users, watchlists and reviews"))
                .components(new Components().addSecuritySchemes("bearerAuth",
                        new SecurityScheme().type(SecurityScheme.Type.HTTP).scheme("bearer").bearerFormat("JWT")))
                .addSecurityItem(new SecurityRequirement().addList("bearerAuth"));
    }
}
