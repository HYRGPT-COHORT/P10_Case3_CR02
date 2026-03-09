package com.deloitte.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.FlightDao;
import com.deloitte.dto.FlightDto;
import com.deloitte.exception.InvalidFlightDataException;
import com.deloitte.model.Flight;
import com.deloitte.model.FlightWithBookingStats;

@Service
public class FlightServiceImpl implements FlightService {

	@Autowired
	FlightDao flightDao;

	@Override
	public List<Flight> searchByRoute(String source, String destination) {
		return flightDao.findBySourceAndDestination(source == null ? "" : source.trim(),
				destination == null ? "" : destination.trim());

	}

	@Override
	public void addFlight(FlightDto flightDto) {
		if (flightDao.existsByFlightNumber(flightDto.getFlightNumber().trim())) {
			throw new InvalidFlightDataException("Flight number '" + flightDto.getFlightNumber() + "' already exists", "addFlight");
		}
		if (flightDto.getSource() == null || flightDto.getSource().trim().isEmpty()) {
            throw new InvalidFlightDataException("Source city is required","addFlight");
        }
        
        if (flightDto.getDestination() == null || flightDto.getDestination().trim().isEmpty()) {
            throw new InvalidFlightDataException("Destination city is required","addFlight" );
        }
        
        if (flightDto.getSource().trim().equalsIgnoreCase(flightDto.getDestination().trim())) {
            throw new InvalidFlightDataException("Source and destination cities cannot be the same","addFlight");
        }
        
        if (flightDto.getDepartureTime() != null && flightDto.getArrivalTime() != null) {
            if (flightDto.getDepartureTime().equals(flightDto.getArrivalTime())) {
                throw new InvalidFlightDataException("Departure time and arrival time cannot be the same","addFlight");
            }
        }
        
        if (flightDto.getCapacity() <= 0) {
            throw new InvalidFlightDataException("Flight capacity must be greater than 0","addFlight" );
        }
        
        flightDao.addFlight(flightDto);
    }

	@Override
	public List<FlightWithBookingStats> getUpcomingFlightsWithBookings() {
		return flightDao.getUpcomingFlightsWithBookings(); 
	}

	@Override
	public List<FlightWithBookingStats> getCompletedFlightsWithBookings() {
		return flightDao.getCompletedFlightsWithBookings(); 
	}
	
	
}

