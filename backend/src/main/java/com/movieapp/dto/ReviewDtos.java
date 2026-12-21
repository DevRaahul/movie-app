package com.movieapp.dto;

import com.movieapp.entity.Review;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import java.time.LocalDateTime;
import java.util.List;

/** JSON shapes for reviews. */
public final class ReviewDtos {

    private ReviewDtos() {
    }

    public record ReviewRequest(
            @NotNull @Min(1) @Max(10) Integer rating,
            @Size(max = 2000) String comment) {
    }

    public record ReviewAuthor(Long id, String name) {
    }

    public record ReviewDto(Long id, int rating, String comment,
                            LocalDateTime createdAt, LocalDateTime updatedAt, ReviewAuthor user) {
        public static ReviewDto from(Review r) {
            return new ReviewDto(r.getId(), r.getRating(), r.getComment(), r.getCreatedAt(), r.getUpdatedAt(),
                    new ReviewAuthor(r.getUser().getId(), r.getUser().getName()));
        }
    }

    /** All reviews of one movie plus the average user rating (null when there are none). */
    public record MovieReviewsResponse(Double averageRating, int count, List<ReviewDto> reviews) {
    }
}
