package com.deloitte.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.mapper.UserRowMapper;
import com.deloitte.model.User;

@Repository
public class UserDaoImpl implements UserDao {
	@Autowired
	JdbcTemplate jdbcTemplate;

	@Override
	public boolean existsByEmail(String email) {
		String sql = "SELECT COUNT(1) FROM user WHERE LOWER(email) = LOWER(?)";
		int cnt = jdbcTemplate.queryForObject(sql, Integer.class, email);
		return cnt > 0;
	}

	@Override
	public int insert(String email, String password, String role) {
		String sql = "INSERT INTO user (email, password, role) VALUES (?, ?, ?)";
		return jdbcTemplate.update(sql, email, password, role);
	}

	@Override
	public User findByEmailAndPassword(String email, String password) {
		String sql = "SELECT user_id, email, password, role FROM `user` " +
                 "WHERE LOWER(email)=LOWER(?) AND password=?";
		try {
			return jdbcTemplate.queryForObject(sql, new UserRowMapper(), email, password);
		} catch (EmptyResultDataAccessException ex) {
			return null;
		}
	}
}

