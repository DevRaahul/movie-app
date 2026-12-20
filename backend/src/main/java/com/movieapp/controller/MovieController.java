package com.movieapp.controller;

import com.movieapp.dto.MovieDetailsDto;
import com.movieapp.dto.MovieDto;
import com.movieapp.dto.PagedResponse;
import com.movieapp.service.MovieService;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/** The URLs the React app calls. Each method = one endpoint. */
@RestController
@RequestMapping("/api/movies")
@Validated
public class MovieController {

    private final MovieService movieService;

    public MovieController(MovieService movieService) {
        this.movieService = movieService;
    }

    // GET /api/movies/popular?page=1
    @GetMapping("/popular")
    public PagedResponse<MovieDto> popular(
            @RequestParam(defaultValue = "1") @Min(1) @Max(500) int page) {
        return movieService.getPopular(page);
    }

    // GET /api/movies/trending
    @GetMapping("/trending")
    public PagedResponse<MovieDto> trending() {
        return movieService.getTrending();
    }

    // GET /api/movies/search?query=inception&page=1
    @GetMapping("/search")
    public PagedResponse<MovieDto> search(
            @RequestParam @NotBlank String query,
            @RequestParam(defaultValue = "1") @Min(1) @Max(500) int page) {
        return movieService.search(query, page);
    }

    // GET /api/movies/27205
    @GetMapping("/{id}")
    public MovieDetailsDto details(@PathVariable @Min(1) long id) {
        return movieService.getDetails(id);
    }
}
