package com.movieapp.dto;

/** One movie in a list (popular, trending, search results). */
public record MovieDto(
        Long id,
        String title,
        String overview,
        String posterPath,
        String backdropPath,
        String releaseDate,
        Double voteAverage) {
}
