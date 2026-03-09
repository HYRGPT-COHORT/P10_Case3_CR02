package com.deloitte.service;

import java.time.LocalDate;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.deloitte.dao.BookingDao;
import com.deloitte.dao.TicketDao;
import com.deloitte.dto.PassengerDto;

@Service
public class PassengerServiceImpl implements PassengerService {

	@Autowired
	private TicketDao ticketDao;

	@Autowired
	private BookingDao bookingDao;

	@Override
	public boolean isBookingOwnedByUser(long bookingId, long userId) {
		long bookingUserId = bookingDao.getUserIdByBookingId(bookingId);
		return bookingUserId == userId;
	}

	@Override
	public int getTotalSeats(long bookingId) {
		return bookingDao.getSeatsByBookingId(bookingId);
	}

	@Override
	public int getPassengersAdded(long bookingId) {
		return ticketDao.countByBookingId(bookingId);
	}

	@Override
	public boolean areAllPassengersAdded(long bookingId) {
		int total = getTotalSeats(bookingId);
		int added = getPassengersAdded(bookingId);
		return added >= total;
	}

	@Override
	@Transactional
	public boolean addPassenger(long bookingId, PassengerDto passengerDto) {
		int total = getTotalSeats(bookingId);
		int done = getPassengersAdded(bookingId);
		int current = done + 1;

		String seatNo = "B" + current;

		LocalDate journeyDate = bookingDao.getJourneyDateByBookingId(bookingId);

		ticketDao.insertPassenger(bookingId, passengerDto.getPassengerName().trim(), passengerDto.getGender(),
				passengerDto.getAge(), journeyDate, seatNo, "CONFIRMED");

		int nowDone = getPassengersAdded(bookingId);

		if (nowDone >= total) {
			bookingDao.updateStatus(bookingId, "CONFIRMED");
			return false;
		}

		return true;
	}

	@Override
	public boolean isValidGender(String gender) {
		return "MALE".equals(gender) || "FEMALE".equals(gender) || "OTHER".equals(gender);
	}
}

