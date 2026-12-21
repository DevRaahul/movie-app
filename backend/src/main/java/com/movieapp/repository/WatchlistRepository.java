package com.movieapp.repository;

import com.movieapp.entity.WatchlistItem;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface WatchlistRepository extends JpaRepository<WatchlistItem, Long> {

    // Newest first; loads the movie in the same query
    @EntityGraph(attributePaths = "movie")
    List<WatchlistItem> findByUserIdOrderByAddedAtDescIdDesc(Long userId);

    boolean existsByUserIdAndMovieId(Long userId, Long movieId);

    long deleteByUserIdAndMovieId(Long userId, Long movieId);
}
