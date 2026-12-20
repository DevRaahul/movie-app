package com.movieapp.dto;

import java.util.List;

/** Everything shown on the movie details page. */
public record MovieDetailsDto(
        Long id,
        String title,
        String overview,
        String posterPath,
        String backdropPath,
        String releaseDate,
        Double voteAverage,
        Integer runtime,
        String tagline,
        List<Genre> genres,
        Credits credits,
        Videos videos) {

    public record Genre(Long id, String name) {
    }

    public record Credits(List<CastMember> cast) {
    }

    public record CastMember(Long id, String name, String character, String profilePath) {
    }

    public record Videos(List<Video> results) {
    }

    public record Video(String id, String key, String name, String site, String type, boolean official) {
    }
}
