package com.movieapp.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.DecimalMax;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

import java.time.LocalDate;
import java.util.List;

/** JSON body for creating or updating a movie (POST / PUT /api/movies). */
public record MovieRequest(
        @NotBlank @Size(max = 255) String title,
        String overview,
        @Size(max = 500) String tagline,
        @Size(max = 500) String posterUrl,
        @Size(max = 500) String backdropUrl,
        LocalDate releaseDate,
        @Min(1) Integer runtime,
        @DecimalMin("0.0") @DecimalMax("10.0") Double voteAverage,
        @Size(max = 50) String trailerKey,
        List<Long> genreIds,
        List<@Valid CastRequest> cast) {

    public record CastRequest(
            @NotBlank @Size(max = 255) String name,
            @Size(max = 255) String character,
            @Size(max = 500) String profileUrl) {
    }
}
