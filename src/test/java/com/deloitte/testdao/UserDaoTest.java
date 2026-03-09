package com.deloitte.testdao;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.context.support.AbstractApplicationContext;

import com.deloitte.config.AppConfig;
import com.deloitte.dao.UserDao;
import com.deloitte.model.User;


public class UserDaoTest {
	
	static ApplicationContext context;
	static UserDao userDao;
	
	@BeforeAll
	static void setUp() {
		context = new AnnotationConfigApplicationContext(AppConfig.class);
		userDao = context.getBean(UserDao.class);
	}
	
	@Test
	void testInsert() {
		int rec = userDao.insert("aman@gmail.com","Aman@123", "USER");
		assertTrue(rec > 0);
		
	}
	
	@Test
	void testExistsByEmail() {
		boolean rec = userDao.existsByEmail("aman@gmail.com");
		assertEquals(false,rec);
	}
	
	@Test
	void testFindByEmailAndPassword() {
		User user = userDao.findByEmailAndPassword("aman@gmail.com", "Aman@123");
		assertNotNull(user);
	}
	
	@AfterAll
	static void tearDown() {
		((AbstractApplicationContext) context).close();
		
	}

}

