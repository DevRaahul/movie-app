package com.movieapp.exception;

/** Thrown when the request clashes with existing data, e.g. an email already in use. Becomes a 409 response. */
public class ConflictException extends RuntimeException {
    public ConflictException(String message) {
        super(message);
    }
}
