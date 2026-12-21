package com.movieapp.controller;

import com.movieapp.dto.MovieDetailsDto;
import com.movieapp.dto.MovieDto;
import com.movieapp.dto.MovieRequest;
import com.movieapp.dto.PagedResponse;
import com.movieapp.service.MovieService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import org.springframework.http.HttpStatus;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/** The URLs the React app calls. Each method = one endpoint. */
@RestController
@RequestMapping("/api/movies")
@Validated
public class MovieController {

    private final MovieService movieService;

    public MovieController(MovieService movieService) {
        this.movieService = movieService;
    }

    // GET /api/movies/popular?page=1          -> all movies
    // GET /api/movies/popular?page=1&genre=3  -> only genre 3
    @GetMapping("/popular")
    public PagedResponse<MovieDto> popular(
            @RequestParam(defaultValue = "1") @Min(1) @Max(500) int page,
            @RequestParam(required = false) Long genre) {
        return movieService.getPopular(page, genre);
    }

    // GET /api/movies/new-releases  -> the 10 most recently released movies
    @GetMapping("/new-releases")
    public List<MovieDto> newReleases() {
        return movieService.getNewReleases();
    }

    // GET /api/movies/search?query=inception&page=1
    @GetMapping("/search")
    public PagedResponse<MovieDto> search(
            @RequestParam @NotBlank String query,
            @RequestParam(defaultValue = "1") @Min(1) @Max(500) int page) {
        return movieService.search(query, page);
    }

    // GET /api/movies/5
    @GetMapping("/{id}")
    public MovieDetailsDto details(@PathVariable @Min(1) long id) {
        return movieService.getDetails(id);
    }

    // ---------- Admin: add / edit / delete movies ----------
    // Only users with the ADMIN role can call these (see SecurityConfig).

    // POST /api/movies   (JSON body)
    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public MovieDetailsDto create(@Valid @RequestBody MovieRequest request) {
        return movieService.create(request);
    }

    // PUT /api/movies/5   (JSON body)
    @PutMapping("/{id}")
    public MovieDetailsDto update(@PathVariable @Min(1) long id, @Valid @RequestBody MovieRequest request) {
        return movieService.update(id, request);
    }

    // DELETE /api/movies/5
    @DeleteMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@PathVariable @Min(1) long id) {
        movieService.delete(id);
    }
}
