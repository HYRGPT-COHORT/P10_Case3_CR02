package com.deloitte.exception;

public class InvalidFlightDataException extends RuntimeException {
    private String source;
    
    public InvalidFlightDataException(String message, String source) {
        super(message);
        this.source = source;
    }
    
    public String getSource() {
        return source;
    }
}