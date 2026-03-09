package com.deloitte.dao;

import java.sql.Date;
import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class TicketDaoImpl implements TicketDao {
	@Autowired
	JdbcTemplate jdbcTemplate;


	@Override
	public int countByBookingId(long bookingId) {
		String sql = "SELECT COUNT(*) FROM ticket WHERE booking_id = ?";
		int c = jdbcTemplate.queryForObject(sql, Integer.class,bookingId);
		return c;
	}

	@Override
	public void insertPassenger(long bookingId, String name, String gender, int age, LocalDate journeyDate,String seatNo, String status) {
		String sql = "INSERT INTO ticket (passenger_name, gender, age, journey_date, seat_no, booking_id, status) "
				+ "VALUES (?,?,?,?,?,?,?)";
		jdbcTemplate.update(sql,name, gender, age, Date.valueOf(journeyDate), seatNo, bookingId, status);
	}

}

