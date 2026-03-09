package com.deloitte.service;

import java.util.List;

import com.deloitte.dto.FlightDto;
import com.deloitte.model.Flight;
import com.deloitte.model.FlightWithBookingStats;

public interface FlightService {
	List<Flight> searchByRoute(String source, String destination);

	void addFlight(FlightDto flightDto);

	List<FlightWithBookingStats> getUpcomingFlightsWithBookings();

	List<FlightWithBookingStats> getCompletedFlightsWithBookings();

}



