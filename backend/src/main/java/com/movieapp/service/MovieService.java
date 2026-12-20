package com.movieapp.service;

import com.movieapp.client.TmdbClient;
import com.movieapp.dto.MovieDetailsDto;
import com.movieapp.dto.MovieDto;
import com.movieapp.dto.PagedResponse;
import org.springframework.stereotype.Service;

/**
 * Business logic for movies. For now it just asks TMDB; later this is where
 * caching or combining TMDB data with our own database (e.g. reviews) happens.
 */
@Service
public class MovieService {

    private final TmdbClient tmdbClient;

    public MovieService(TmdbClient tmdbClient) {
        this.tmdbClient = tmdbClient;
    }

    public PagedResponse<MovieDto> getPopular(int page) {
        return tmdbClient.getPopular(page);
    }

    public PagedResponse<MovieDto> getTrending() {
        return tmdbClient.getTrending();
    }

    public PagedResponse<MovieDto> search(String query, int page) {
        return tmdbClient.search(query, page);
    }

    public MovieDetailsDto getDetails(long id) {
        return tmdbClient.getDetails(id);
    }
}
