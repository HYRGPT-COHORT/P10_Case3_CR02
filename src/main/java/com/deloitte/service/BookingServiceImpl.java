package com.deloitte.service;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.deloitte.dao.BookingDao;
import com.deloitte.dao.FlightDao;
import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;

@Service
public class BookingServiceImpl implements BookingService {

	@Autowired
	private BookingDao bookingDao;

	@Autowired
	private FlightDao flightDao;

	@Override
	@Transactional
	public long book(long userId, long flightId, LocalDate journeyDate, int passengers) {
		
		int available = flightDao.getAvailableSeats(flightId, journeyDate);
		if (passengers > available) {
			return -1L;
		}

		return bookingDao.createBookingIfSeatsAvailable(userId, flightId, journeyDate, passengers);
	}

	@Override
	public String getFlightNumber(long flightId) {
		return flightDao.getFlightNumber(flightId);
	}

	@Override
	public int getAvailableSeats(long flightId, LocalDate journeyDate) {
		return flightDao.getAvailableSeats(flightId, journeyDate);
	}

	@Override
	public boolean isBookingOwnedByUser(long bookingId, long userId) {
		long bookingUserId = bookingDao.getUserIdByBookingId(bookingId);
		return bookingUserId == userId;
	}

	@Override
	public List<Booking> getUserBookings(long userId) {
		return bookingDao.getBookingsByUserId(userId);
	}

	@Override
	@Transactional
	public boolean cancelBooking(long bookingId) {
		return bookingDao.cancelBooking(bookingId);
	}

	@Override
	public Booking getBookingWithFlightDetails(long bookingId) {
		return bookingDao.getBookingWithFlightDetails(bookingId);
	}

	@Override
	public List<Passenger> getPassengersByBooking(long bookingId) {
		return bookingDao.getPassengersByBookingId(bookingId);
	}

	@Override
	public String validateJourneyDate(String dateString) {
		if (dateString == null || dateString.trim().isEmpty()) {
			return "Journey date is required";
		}

		try {
			LocalDate journeyDate = LocalDate.parse(dateString);
			if (journeyDate.isBefore(LocalDate.now())) {
				return "Journey date cannot be in the past";
			}
			return null; 
		} catch (DateTimeParseException ex) {
			return "Invalid date format";
		}
	}

	@Override
	public String validatePassengerCount(int requestedSeats, int availableSeats) {
		if (requestedSeats > availableSeats) {
			return "Maximum " + availableSeats + " passenger(s) allowed";
		}
		return null; 
	}

}

