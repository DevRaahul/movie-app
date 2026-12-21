package com.movieapp.repository;

import com.movieapp.entity.Review;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface ReviewRepository extends JpaRepository<Review, Long> {

    // Newest first; loads the author in the same query
    @EntityGraph(attributePaths = "user")
    List<Review> findByMovieIdOrderByCreatedAtDescIdDesc(Long movieId);

    boolean existsByUserIdAndMovieId(Long userId, Long movieId);

    @Query("select avg(r.rating) from Review r where r.movie.id = :movieId")
    Double averageRatingForMovie(Long movieId);
}
