package com.movieapp.dto;

import com.movieapp.entity.CastMember;
import com.movieapp.entity.Genre;
import com.movieapp.entity.Movie;

import java.util.Comparator;

/** Converts database entities into the JSON shapes (DTOs) we send to the frontend. */
public final class MovieMapper {

    private MovieMapper() {
    }

    public static MovieDto toDto(Movie m) {
        return new MovieDto(m.getId(), m.getTitle(), m.getOverview(), m.getPosterUrl(),
                m.getBackdropUrl(), m.getReleaseDate(), m.getVoteAverage());
    }

    public static MovieDetailsDto toDetailsDto(Movie m) {
        return new MovieDetailsDto(
                m.getId(), m.getTitle(), m.getOverview(), m.getTagline(), m.getPosterUrl(),
                m.getBackdropUrl(), m.getReleaseDate(), m.getRuntime(), m.getVoteAverage(),
                m.getTrailerKey(),
                m.getGenres().stream()
                        .sorted(Comparator.comparing(Genre::getName))
                        .map(MovieMapper::toDto)
                        .toList(),
                m.getCast().stream()
                        .sorted(Comparator.comparingInt(CastMember::getCastOrder))
                        .map(c -> new CastMemberDto(c.getId(), c.getName(), c.getCharacterName(), c.getProfileUrl()))
                        .toList());
    }

    public static GenreDto toDto(Genre g) {
        return new GenreDto(g.getId(), g.getName());
    }
}
