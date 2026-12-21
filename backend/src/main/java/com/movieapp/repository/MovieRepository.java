package com.movieapp.repository;

import com.movieapp.entity.Movie;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

/**
 * Spring Data writes the SQL for us from the method names.
 * JpaRepository already gives: findAll, findById, save, deleteById, count, ...
 */
public interface MovieRepository extends JpaRepository<Movie, Long> {

    // Movies that have a given genre (genre filter on the Home page)
    Page<Movie> findByGenresId(Long genreId, Pageable pageable);

    // SELECT ... WHERE LOWER(title) LIKE LOWER('%query%')
    Page<Movie> findByTitleContainingIgnoreCase(String query, Pageable pageable);

    // The 10 most recently released movies (not counting ones that come out in the future)
    List<Movie> findTop10ByReleaseDateLessThanEqualOrderByReleaseDateDesc(LocalDate today);

    // Load a movie together with its genres in one query (for the details page).
    // The cast is loaded by a second query when first used. Loading both lists in one
    // query would repeat every actor once per genre (3 genres x 10 actors = 30 rows).
    @EntityGraph(attributePaths = "genres")
    Optional<Movie> findWithDetailsById(Long id);
}
