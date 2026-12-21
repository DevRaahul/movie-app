package com.movieapp.dto;

import java.time.LocalDate;
import java.util.List;

/** Everything shown on the movie details page. */
public record MovieDetailsDto(
        Long id,
        String title,
        String overview,
        String tagline,
        String posterUrl,
        String backdropUrl,
        LocalDate releaseDate,
        Integer runtime,
        double voteAverage,
        String trailerKey,
        List<GenreDto> genres,
        List<CastMemberDto> cast) {
}
