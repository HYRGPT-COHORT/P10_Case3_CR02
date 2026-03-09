package com.deloitte.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.deloitte.model.FlightWithBookingStats;

public class FlightWithBookingStatsRowMapper implements RowMapper<FlightWithBookingStats >{
	@Override
    public FlightWithBookingStats mapRow(ResultSet rs, int rowNum) throws SQLException {
        FlightWithBookingStats flight = new FlightWithBookingStats();
        
        flight.setFlightId(rs.getLong("flight_id"));
        flight.setFlightNumber(rs.getString("flight_number"));
        flight.setSource(rs.getString("source"));
        flight.setDestination(rs.getString("destination"));
        flight.setDepartureTime(rs.getString("departure_time"));
        flight.setArrivalTime(rs.getString("arrival_time"));
        flight.setCapacity(rs.getInt("capacity"));
        flight.setPricePerSeat(rs.getDouble("price_per_seat"));
        
        flight.setJourneyDate(rs.getDate("journey_date").toLocalDate());
        flight.setTotalBookings(rs.getInt("total_bookings"));
        flight.setTotalSeatsBooked(rs.getInt("total_seats_booked"));
        flight.setTotalRevenue(rs.getDouble("total_revenue"));
        
        return flight;
	}

}

