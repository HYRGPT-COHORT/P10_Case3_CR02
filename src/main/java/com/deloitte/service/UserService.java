package com.deloitte.service;

import com.deloitte.model.User;

public interface UserService {
	boolean register(String email, String rawPassword, String role);
	User authenticate(String email, String rawPassword);

}

