package com.movieapp.client;

import com.movieapp.dto.MovieDetailsDto;
import com.movieapp.dto.MovieDto;
import com.movieapp.dto.PagedResponse;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

/** The only class that talks to TMDB. */
@Component
public class TmdbClient {

    private static final ParameterizedTypeReference<PagedResponse<MovieDto>> MOVIE_PAGE =
            new ParameterizedTypeReference<>() {
            };

    private final RestClient restClient;

    public TmdbClient(RestClient tmdbRestClient) {
        this.restClient = tmdbRestClient;
    }

    public PagedResponse<MovieDto> getPopular(int page) {
        return restClient.get()
                .uri("/movie/popular?page={page}", page)
                .retrieve()
                .body(MOVIE_PAGE);
    }

    public PagedResponse<MovieDto> getTrending() {
        return restClient.get()
                .uri("/trending/movie/week")
                .retrieve()
                .body(MOVIE_PAGE);
    }

    public PagedResponse<MovieDto> search(String query, int page) {
        return restClient.get()
                .uri("/search/movie?query={query}&page={page}", query, page)
                .retrieve()
                .body(MOVIE_PAGE);
    }

    public MovieDetailsDto getDetails(long id) {
        return restClient.get()
                .uri("/movie/{id}?append_to_response=credits,videos", id)
                .retrieve()
                .body(MovieDetailsDto.class);
    }
}
