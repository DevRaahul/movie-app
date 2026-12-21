package com.movieapp.exception;

/** Thrown when a user tries to change something that isn't theirs. Becomes a 403 response. */
public class ForbiddenException extends RuntimeException {
    public ForbiddenException(String message) {
        super(message);
    }
}
