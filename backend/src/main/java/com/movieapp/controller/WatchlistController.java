package com.movieapp.controller;

import com.movieapp.dto.MovieDto;
import com.movieapp.security.CurrentUser;
import com.movieapp.service.WatchlistService;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/** The logged-in user's watchlist. Every endpoint needs a token. */
@RestController
@RequestMapping("/api/watchlist")
public class WatchlistController {

    private final WatchlistService watchlistService;

    public WatchlistController(WatchlistService watchlistService) {
        this.watchlistService = watchlistService;
    }

    // GET /api/watchlist
    @GetMapping
    public List<MovieDto> list(@AuthenticationPrincipal Jwt jwt) {
        return watchlistService.getWatchlist(CurrentUser.id(jwt));
    }

    // POST /api/watchlist/5
    @PostMapping("/{movieId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void add(@AuthenticationPrincipal Jwt jwt, @PathVariable Long movieId) {
        watchlistService.add(CurrentUser.id(jwt), movieId);
    }

    // DELETE /api/watchlist/5
    @DeleteMapping("/{movieId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void remove(@AuthenticationPrincipal Jwt jwt, @PathVariable Long movieId) {
        watchlistService.remove(CurrentUser.id(jwt), movieId);
    }
}
