package com.deloitte.dao;

import java.time.LocalDate;
import java.util.List;

import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;

public interface BookingDao {
	long createBookingIfSeatsAvailable(long userId, long flightId, LocalDate journeyDate, int seats);

	int getSeatsByBookingId(long bookingId);

	LocalDate getJourneyDateByBookingId(long bookingId);

	long getUserIdByBookingId(long bookingId);

	void updateStatus(long bookingId, String status);

	List<Booking> getBookingsByUserId(long userId);

	boolean cancelBooking(long bookingId);

	Booking getBookingWithFlightDetails(long bookingId);

	List<Passenger> getPassengersByBookingId(long bookingId);

}


