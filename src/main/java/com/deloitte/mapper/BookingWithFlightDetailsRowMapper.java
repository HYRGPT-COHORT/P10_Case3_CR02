package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Booking;

public class BookingWithFlightDetailsRowMapper implements RowMapper<Booking>{
	@Override
	public Booking mapRow(ResultSet rs, int rowNum) throws SQLException {
		Booking booking = new Booking();
		booking.setBookingId(rs.getLong("booking_id"));
		booking.setJourneyDate(rs.getDate("journey_date").toLocalDate());
		booking.setSeats(rs.getInt("seats"));
		booking.setStatus(rs.getString("status"));
		booking.setBookingDate(rs.getDate("booking_date"));
		booking.setFlightNumber(rs.getString("flight_number"));
		booking.setFlightId(rs.getLong("flight_id"));
		booking.setSource(rs.getString("source"));
		booking.setDestination(rs.getString("destination"));
		booking.setDepartureTime(rs.getString("departure_time"));
		booking.setArrivalTime(rs.getString("arrival_time"));
		return booking;
	}

}

