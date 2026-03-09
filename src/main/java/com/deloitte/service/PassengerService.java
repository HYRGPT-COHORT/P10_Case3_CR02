package com.deloitte.service;

import com.deloitte.dto.PassengerDto;

public interface PassengerService {
	boolean isBookingOwnedByUser(long bookingId, long userId);

	int getTotalSeats(long bookingId);

	int getPassengersAdded(long bookingId);

	boolean areAllPassengersAdded(long bookingId);

	boolean addPassenger(long bookingId, PassengerDto passengerDto);

	boolean isValidGender(String gender);

}


