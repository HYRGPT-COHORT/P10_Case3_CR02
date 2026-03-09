package com.deloitte.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.UserDao;
import com.deloitte.exception.EmailAlreadyExistsException;
import com.deloitte.exception.InvalidCredentialsException;
import com.deloitte.model.User;

@Service
public class UserServiceImpl implements UserService {
	@Autowired
	UserDao userDao;

	@Override
	public boolean register(String email, String rawPassword, String role) {
		String e = email == null ? "" : email.trim().toLowerCase();
		String r = role == null ? "" : role.trim().toUpperCase();

		if (userDao.existsByEmail(e)) {
			throw new EmailAlreadyExistsException(
					"Email '" + email + "' is already registered. Please use a different email.", "signup");
		}

		return userDao.insert(e, rawPassword, r) == 1;
	}

	@Override
	public User authenticate(String email, String rawPassword) {
		String e = email == null ? "" : email.trim().toLowerCase();
		User user = userDao.findByEmailAndPassword(e, rawPassword);

		
		if (user == null) {
			throw new InvalidCredentialsException("Invalid email or password. Please try again.", "login");
		}

		return user;
	}
}

