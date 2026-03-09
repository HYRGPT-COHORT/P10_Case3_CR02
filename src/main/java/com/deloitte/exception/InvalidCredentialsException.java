package com.deloitte.exception;

public class InvalidCredentialsException extends RuntimeException {
    private String source;
    
    public InvalidCredentialsException(String message, String source) {
        super(message);
        this.source = source;
    }
    
    public String getSource() {
        return source;
    }
}

