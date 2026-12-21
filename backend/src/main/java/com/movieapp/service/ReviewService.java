package com.movieapp.service;

import com.movieapp.dto.ReviewDtos.MovieReviewsResponse;
import com.movieapp.dto.ReviewDtos.ReviewDto;
import com.movieapp.dto.ReviewDtos.ReviewRequest;
import com.movieapp.entity.Movie;
import com.movieapp.entity.Review;
import com.movieapp.entity.User;
import com.movieapp.exception.ConflictException;
import com.movieapp.exception.ForbiddenException;
import com.movieapp.exception.NotFoundException;
import com.movieapp.exception.UnauthorizedException;
import com.movieapp.repository.MovieRepository;
import com.movieapp.repository.ReviewRepository;
import com.movieapp.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/** Users' ratings and comments on movies. */
@Service
@Transactional(readOnly = true)
public class ReviewService {

    private final ReviewRepository reviewRepository;
    private final MovieRepository movieRepository;
    private final UserRepository userRepository;

    public ReviewService(ReviewRepository reviewRepository, MovieRepository movieRepository,
                         UserRepository userRepository) {
        this.reviewRepository = reviewRepository;
        this.movieRepository = movieRepository;
        this.userRepository = userRepository;
    }

    public MovieReviewsResponse getForMovie(Long movieId) {
        if (!movieRepository.existsById(movieId)) {
            throw new NotFoundException("Movie " + movieId + " not found");
        }
        List<ReviewDto> reviews = reviewRepository.findByMovieIdOrderByCreatedAtDescIdDesc(movieId).stream()
                .map(ReviewDto::from)
                .toList();
        Double average = reviewRepository.averageRatingForMovie(movieId);
        return new MovieReviewsResponse(
                average == null ? null : Math.round(average * 10) / 10.0, reviews.size(), reviews);
    }

    @Transactional
    public ReviewDto create(Long userId, Long movieId, ReviewRequest request) {
        Movie movie = movieRepository.findById(movieId)
                .orElseThrow(() -> new NotFoundException("Movie " + movieId + " not found"));
        if (reviewRepository.existsByUserIdAndMovieId(userId, movieId)) {
            throw new ConflictException("You have already reviewed this movie. Edit your review instead.");
        }
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new UnauthorizedException("Your account no longer exists"));
        Review review = new Review();
        review.setUser(user);
        review.setMovie(movie);
        apply(review, request);
        return ReviewDto.from(reviewRepository.saveAndFlush(review));
    }

    @Transactional
    public ReviewDto update(Long userId, Long reviewId, ReviewRequest request) {
        Review review = find(reviewId);
        if (!review.getUser().getId().equals(userId)) {
            throw new ForbiddenException("You can only edit your own reviews");
        }
        apply(review, request);
        return ReviewDto.from(reviewRepository.saveAndFlush(review));
    }

    @Transactional
    public void delete(Long userId, boolean isAdmin, Long reviewId) {
        Review review = find(reviewId);
        if (!isAdmin && !review.getUser().getId().equals(userId)) {
            throw new ForbiddenException("You can only delete your own reviews");
        }
        reviewRepository.delete(review);
    }

    private Review find(Long reviewId) {
        return reviewRepository.findById(reviewId)
                .orElseThrow(() -> new NotFoundException("Review " + reviewId + " not found"));
    }

    private static void apply(Review review, ReviewRequest request) {
        review.setRating(request.rating());
        String comment = request.comment() == null ? null : request.comment().trim();
        review.setComment(comment == null || comment.isEmpty() ? null : comment);
    }
}
