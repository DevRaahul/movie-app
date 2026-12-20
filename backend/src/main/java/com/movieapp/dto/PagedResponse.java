package com.movieapp.dto;

import java.util.List;

/** A page of results, e.g. page 2 of popular movies. */
public record PagedResponse<T>(int page, List<T> results, int totalPages, int totalResults) {
}
