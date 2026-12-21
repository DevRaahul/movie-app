package com.movieapp.service;

import com.movieapp.dto.MovieDto;
import com.movieapp.dto.MovieMapper;
import com.movieapp.entity.Movie;
import com.movieapp.entity.User;
import com.movieapp.entity.WatchlistItem;
import com.movieapp.exception.NotFoundException;
import com.movieapp.exception.UnauthorizedException;
import com.movieapp.repository.MovieRepository;
import com.movieapp.repository.UserRepository;
import com.movieapp.repository.WatchlistRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/** Each user's saved movies. */
@Service
@Transactional(readOnly = true)
public class WatchlistService {

    private final WatchlistRepository watchlistRepository;
    private final MovieRepository movieRepository;
    private final UserRepository userRepository;

    public WatchlistService(WatchlistRepository watchlistRepository, MovieRepository movieRepository,
                            UserRepository userRepository) {
        this.watchlistRepository = watchlistRepository;
        this.movieRepository = movieRepository;
        this.userRepository = userRepository;
    }

    public List<MovieDto> getWatchlist(Long userId) {
        return watchlistRepository.findByUserIdOrderByAddedAtDescIdDesc(userId).stream()
                .map(item -> MovieMapper.toDto(item.getMovie()))
                .toList();
    }

    @Transactional
    public void add(Long userId, Long movieId) {
        if (watchlistRepository.existsByUserIdAndMovieId(userId, movieId)) {
            return; // already saved: nothing to do
        }
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new UnauthorizedException("Your account no longer exists"));
        Movie movie = movieRepository.findById(movieId)
                .orElseThrow(() -> new NotFoundException("Movie " + movieId + " not found"));
        watchlistRepository.save(new WatchlistItem(user, movie));
    }

    @Transactional
    public void remove(Long userId, Long movieId) {
        watchlistRepository.deleteByUserIdAndMovieId(userId, movieId);
    }
}
