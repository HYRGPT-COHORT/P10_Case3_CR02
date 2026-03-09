package com.deloitte.exception;

public class EmailAlreadyExistsException extends RuntimeException {
    private String source;
    
    public EmailAlreadyExistsException(String message, String source) {
        super(message);
        this.source = source;
    }
    
    public String getSource() {
        return source;
    }
}
