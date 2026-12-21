package com.movieapp.exception;

/** Thrown when something the client asked for doesn't exist. Becomes a 404 response. */
public class NotFoundException extends RuntimeException {
    public NotFoundException(String message) {
        super(message);
    }
}
