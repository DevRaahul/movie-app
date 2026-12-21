package com.movieapp.dto;

import java.time.LocalDate;

/** One movie in a list (popular, new releases, search results). */
public record MovieDto(
        Long id,
        String title,
        String overview,
        String posterUrl,
        String backdropUrl,
        LocalDate releaseDate,
        double voteAverage) {
}
