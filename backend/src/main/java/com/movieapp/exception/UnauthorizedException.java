package com.movieapp.exception;

/** Thrown when login details are wrong. Becomes a 401 response. */
public class UnauthorizedException extends RuntimeException {
    public UnauthorizedException(String message) {
        super(message);
    }
}
