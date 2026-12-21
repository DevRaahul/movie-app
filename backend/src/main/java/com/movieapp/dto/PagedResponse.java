package com.movieapp.dto;

import org.springframework.data.domain.Page;

import java.util.List;
import java.util.function.Function;

/** A page of results, e.g. page 2 of popular movies. Pages start at 1 for the frontend. */
public record PagedResponse<T>(int page, List<T> results, int totalPages, long totalResults) {

    /** Converts a Spring Data Page (which counts pages from 0) into our response. */
    public static <E, T> PagedResponse<T> from(Page<E> page, Function<E, T> mapper) {
        return new PagedResponse<>(
                page.getNumber() + 1,
                page.getContent().stream().map(mapper).toList(),
                page.getTotalPages(),
                page.getTotalElements());
    }
}
