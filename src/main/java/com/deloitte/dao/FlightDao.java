package com.deloitte.dao;

import java.time.LocalDate;
import java.util.List;

import com.deloitte.dto.FlightDto;
import com.deloitte.model.Flight;
import com.deloitte.model.FlightWithBookingStats;

public interface FlightDao {
	List<Flight> findBySourceAndDestination(String source, String destination);

	String getFlightNumber(long flightId);

	int getCapacity(long flightId);

	double getPricePerSeat(long flightId);

	int getAvailableSeats(long flightId, LocalDate journeyDate);

	void addFlight(FlightDto flightDto);

	List<FlightWithBookingStats> getUpcomingFlightsWithBookings();

	List<FlightWithBookingStats> getCompletedFlightsWithBookings();
	
	boolean existsByFlightNumber(String flightNumber); 

}


