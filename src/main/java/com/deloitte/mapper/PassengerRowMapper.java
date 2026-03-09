package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.Passenger;

public class PassengerRowMapper implements RowMapper<Passenger>{
	 @Override
	    public Passenger mapRow(ResultSet rs, int rowNum) throws SQLException {
	        Passenger passenger = new Passenger();
	        passenger.setPassengerId(rs.getLong("pnr_no"));
	        passenger.setName(rs.getString("passenger_name"));
	        passenger.setAge(rs.getInt("age"));
	        passenger.setGender(rs.getString("gender"));
	        passenger.setSeatNumber(rs.getString("seat_no"));
	        return passenger;
	    }

}



