package com.movieapp.controller;

import com.movieapp.dto.ReviewDtos.MovieReviewsResponse;
import com.movieapp.dto.ReviewDtos.ReviewDto;
import com.movieapp.dto.ReviewDtos.ReviewRequest;
import com.movieapp.security.CurrentUser;
import com.movieapp.service.ReviewService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class ReviewController {

    private final ReviewService reviewService;

    public ReviewController(ReviewService reviewService) {
        this.reviewService = reviewService;
    }

    // GET /api/movies/5/reviews  (anyone)
    @GetMapping("/api/movies/{movieId}/reviews")
    public MovieReviewsResponse list(@PathVariable Long movieId) {
        return reviewService.getForMovie(movieId);
    }

    // POST /api/movies/5/reviews  { rating, comment }  (logged in)
    @PostMapping("/api/movies/{movieId}/reviews")
    @ResponseStatus(HttpStatus.CREATED)
    public ReviewDto create(@AuthenticationPrincipal Jwt jwt, @PathVariable Long movieId,
                            @Valid @RequestBody ReviewRequest request) {
        return reviewService.create(CurrentUser.id(jwt), movieId, request);
    }

    // PUT /api/reviews/12  (only the author)
    @PutMapping("/api/reviews/{id}")
    public ReviewDto update(@AuthenticationPrincipal Jwt jwt, @PathVariable Long id,
                            @Valid @RequestBody ReviewRequest request) {
        return reviewService.update(CurrentUser.id(jwt), id, request);
    }

    // DELETE /api/reviews/12  (the author, or an admin)
    @DeleteMapping("/api/reviews/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void delete(@AuthenticationPrincipal Jwt jwt, @PathVariable Long id) {
        reviewService.delete(CurrentUser.id(jwt), CurrentUser.isAdmin(jwt), id);
    }
}
