package com.deloitte.dao;

import java.time.LocalDate;

public interface TicketDao {
	int countByBookingId(long bookingId);

	void insertPassenger(long bookingId, String name, String gender, int age, LocalDate journeyDate, String seatNo,
			String status);

}

