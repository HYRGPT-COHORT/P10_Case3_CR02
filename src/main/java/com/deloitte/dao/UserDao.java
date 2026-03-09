package com.deloitte.dao;

import com.deloitte.model.User;

public interface UserDao {
	 boolean existsByEmail(String email);
	 int insert(String email, String password, String role);
	 User findByEmailAndPassword(String email, String password);

}



