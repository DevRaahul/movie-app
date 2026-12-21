package com.movieapp.exception;

/** Thrown when the client sent invalid data. Becomes a 400 response. */
public class BadRequestException extends RuntimeException {
    public BadRequestException(String message) {
        super(message);
    }
}
