package com.movieapp.service;

import com.movieapp.dto.MovieDetailsDto;
import com.movieapp.dto.MovieDto;
import com.movieapp.dto.MovieMapper;
import com.movieapp.dto.MovieRequest;
import com.movieapp.dto.PagedResponse;
import com.movieapp.entity.CastMember;
import com.movieapp.entity.Genre;
import com.movieapp.entity.Movie;
import com.movieapp.exception.BadRequestException;
import com.movieapp.exception.NotFoundException;
import com.movieapp.repository.GenreRepository;
import com.movieapp.repository.MovieRepository;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;

/** Business logic for movies: reads and writes the movies tables through the repositories. */
@Service
@Transactional(readOnly = true) // every method runs in a database transaction
public class MovieService {

    private static final int PAGE_SIZE = 20;

    private final MovieRepository movieRepository;
    private final GenreRepository genreRepository;

    public MovieService(MovieRepository movieRepository, GenreRepository genreRepository) {
        this.movieRepository = movieRepository;
        this.genreRepository = genreRepository;
    }

    // ---------- Reading ----------

    /** Most popular first. If genreId is given, only movies with that genre. */
    public PagedResponse<MovieDto> getPopular(int page, Long genreId) {
        var pageable = PageRequest.of(page - 1, PAGE_SIZE,
                Sort.by(Sort.Order.desc("popularity"), Sort.Order.asc("id")));
        var movies = genreId == null
                ? movieRepository.findAll(pageable)
                : movieRepository.findByGenresId(genreId, pageable);
        return PagedResponse.from(movies, MovieMapper::toDto);
    }

    public List<MovieDto> getNewReleases() {
        return movieRepository.findTop10ByReleaseDateLessThanEqualOrderByReleaseDateDesc(LocalDate.now()).stream()
                .map(MovieMapper::toDto)
                .toList();
    }

    public PagedResponse<MovieDto> search(String query, int page) {
        var pageable = PageRequest.of(page - 1, PAGE_SIZE,
                Sort.by(Sort.Order.desc("popularity"), Sort.Order.asc("id")));
        return PagedResponse.from(
                movieRepository.findByTitleContainingIgnoreCase(query.trim(), pageable), MovieMapper::toDto);
    }

    public MovieDetailsDto getDetails(long id) {
        return MovieMapper.toDetailsDto(findWithDetails(id));
    }

    // ---------- Writing (admin) ----------

    @Transactional
    public MovieDetailsDto create(MovieRequest request) {
        Movie movie = new Movie();
        applyRequest(movie, request);
        return MovieMapper.toDetailsDto(movieRepository.save(movie));
    }

    @Transactional
    public MovieDetailsDto update(long id, MovieRequest request) {
        Movie movie = findWithDetails(id);
        applyRequest(movie, request);
        return MovieMapper.toDetailsDto(movie); // changes are saved automatically at the end of the transaction
    }

    @Transactional
    public void delete(long id) {
        if (!movieRepository.existsById(id)) {
            throw new NotFoundException("Movie " + id + " not found");
        }
        movieRepository.deleteById(id);
    }

    // ---------- Helpers ----------

    private Movie findWithDetails(long id) {
        return movieRepository.findWithDetailsById(id)
                .orElseThrow(() -> new NotFoundException("Movie " + id + " not found"));
    }

    /** Copies the request fields onto the entity. */
    private void applyRequest(Movie movie, MovieRequest r) {
        movie.setTitle(r.title().trim());
        movie.setOverview(r.overview());
        movie.setTagline(r.tagline());
        movie.setPosterUrl(r.posterUrl());
        movie.setBackdropUrl(r.backdropUrl());
        movie.setReleaseDate(r.releaseDate());
        movie.setRuntime(r.runtime());
        movie.setVoteAverage(r.voteAverage() == null ? 0 : r.voteAverage());
        movie.setTrailerKey(r.trailerKey());
        movie.setGenres(new HashSet<>(loadGenres(r.genreIds())));
        movie.replaceCast(r.cast() == null ? List.of() : r.cast().stream()
                .map(c -> {
                    CastMember member = new CastMember();
                    member.setName(c.name().trim());
                    member.setCharacterName(c.character());
                    member.setProfileUrl(c.profileUrl());
                    return member;
                })
                .toList());
    }

    private List<Genre> loadGenres(List<Long> ids) {
        if (ids == null || ids.isEmpty()) {
            return List.of();
        }
        List<Long> unique = ids.stream().filter(Objects::nonNull).distinct().toList();
        List<Genre> genres = genreRepository.findAllById(unique);
        if (genres.size() != unique.size()) {
            throw new BadRequestException("Unknown genre id in " + unique);
        }
        return genres;
    }
}
