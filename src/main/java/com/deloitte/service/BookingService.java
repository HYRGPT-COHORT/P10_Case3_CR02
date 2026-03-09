package com.deloitte.service;

import java.time.LocalDate;
import java.util.List;


import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;

public interface BookingService {
	long book(long userId, long flightId, LocalDate journeyDate, int passengers);

	String getFlightNumber(long flightId);

	int getAvailableSeats(long flightId, LocalDate journeyDate);

	boolean isBookingOwnedByUser(long bookingId, long userId);

	List<Booking> getUserBookings(long userId);

	boolean cancelBooking(long bookingId);

	Booking getBookingWithFlightDetails(long bookingId);

	List<Passenger> getPassengersByBooking(long bookingId);

	String validateJourneyDate(String dateString);

	String validatePassengerCount(int requestedSeats, int availableSeats);

}

