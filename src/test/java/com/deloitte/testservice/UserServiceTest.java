package com.deloitte.testservice;


import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.context.support.AbstractApplicationContext;

import com.deloitte.config.AppConfig;
import com.deloitte.model.User;
import com.deloitte.service.UserService;


public class UserServiceTest {
	
	static ApplicationContext context;
	static UserService userService;
	
	@BeforeAll
	static void setUp() {
		context = new AnnotationConfigApplicationContext(AppConfig.class);
		userService = context.getBean(UserService.class);
	}
	
	@Test
	void testRegister() {
		boolean rec = userService.register("aman@gmail.com", "Aman@123", "User");
		assertTrue(rec);
	}
	
	@Test
	void testAuthenticate() {
		User user = userService.authenticate("admin1@gmail.com", "Admin@123");
		assertTrue(user.getRole().equals("USER"));
	}
	
	@AfterAll
	static void tearDown() {
		((AbstractApplicationContext) context).close();
		
	}

}

