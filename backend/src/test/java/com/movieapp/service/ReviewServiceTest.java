package com.movieapp.service;

import com.movieapp.dto.ReviewDtos.ReviewRequest;
import com.movieapp.entity.Review;
import com.movieapp.entity.User;
import com.movieapp.exception.ForbiddenException;
import com.movieapp.exception.NotFoundException;
import com.movieapp.repository.MovieRepository;
import com.movieapp.repository.ReviewRepository;
import com.movieapp.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/** A plain unit test: the repositories are fakes (mocks), no database involved. */
@ExtendWith(MockitoExtension.class)
class ReviewServiceTest {

    @Mock
    ReviewRepository reviewRepository;
    @Mock
    MovieRepository movieRepository;
    @Mock
    UserRepository userRepository;
    @InjectMocks
    ReviewService reviewService;

    private Review annsReview;

    @BeforeEach
    void setUp() {
        User ann = new User();
        ann.setId(1L);
        annsReview = new Review();
        annsReview.setId(10L);
        annsReview.setUser(ann);
    }

    @Test
    void otherUsersCannotEditAReview() {
        when(reviewRepository.findById(10L)).thenReturn(Optional.of(annsReview));
        assertThatThrownBy(() -> reviewService.update(2L, 10L, new ReviewRequest(5, null)))
                .isInstanceOf(ForbiddenException.class);
    }

    @Test
    void otherUsersCannotDeleteAReviewButAdminsCan() {
        when(reviewRepository.findById(10L)).thenReturn(Optional.of(annsReview));
        assertThatThrownBy(() -> reviewService.delete(2L, false, 10L)).isInstanceOf(ForbiddenException.class);
        verify(reviewRepository, never()).delete(annsReview);

        reviewService.delete(2L, true, 10L);
        verify(reviewRepository).delete(annsReview);
    }

    @Test
    void reviewsOfAMissingMovieGive404() {
        when(movieRepository.existsById(99L)).thenReturn(false);
        assertThatThrownBy(() -> reviewService.getForMovie(99L)).isInstanceOf(NotFoundException.class);
    }
}
