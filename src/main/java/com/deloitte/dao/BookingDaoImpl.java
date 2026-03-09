package com.deloitte.dao;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.deloitte.mapper.BookingRowMapper;
import com.deloitte.mapper.BookingWithFlightDetailsRowMapper;
import com.deloitte.mapper.PassengerRowMapper;
import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;

@Repository
public class BookingDaoImpl implements BookingDao {

	@Autowired
	JdbcTemplate jdbcTemplate;
    
	// Creates booking only if sufficient seats are available
	@Override
	public long createBookingIfSeatsAvailable(long userId, long flightId, LocalDate journeyDate, int seats) {
		String sql = "INSERT INTO booking (journey_date, seats, total_price, flight_id, user_id) "
				+ "SELECT ?, ?, (? * f.price_per_seat), f.flight_id, ? " + "FROM flight f " + "WHERE f.flight_id = ? "
				+ "AND (f.capacity - COALESCE((" + "  SELECT SUM(b.seats) FROM booking b "
				+ "  WHERE b.flight_id = f.flight_id " + "    AND b.journey_date = ? "
				+ "    AND b.status IN ('PENDING','CONFIRMED')" + "), 0)) >= ?";

		KeyHolder keyHolder = new GeneratedKeyHolder();

		int rows = jdbcTemplate.update(con -> {
			PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
			int i = 1;
			ps.setDate(i++, Date.valueOf(journeyDate));
			ps.setInt(i++, seats);
			ps.setInt(i++, seats);
			ps.setLong(i++, userId);
			ps.setLong(i++, flightId);
			ps.setDate(i++, Date.valueOf(journeyDate));
			ps.setInt(i++, seats);
			return ps;
		}, keyHolder);

		if (rows == 0)
			return -1L;

		Number key = keyHolder.getKey();
		return (key == null) ? -1L : key.longValue();
	}

	@Override
	public int getSeatsByBookingId(long bookingId) {
		String sql = "SELECT seats FROM booking WHERE booking_id = ?";
		int s = jdbcTemplate.queryForObject(sql, Integer.class, bookingId);
		return s;
	}

	@Override
	public LocalDate getJourneyDateByBookingId(long bookingId) {
		String sql = "SELECT journey_date FROM booking WHERE booking_id = ?";
		Date d = jdbcTemplate.queryForObject(sql, Date.class, bookingId);
		return d == null ? null : d.toLocalDate();
	}



	@Override
	public void updateStatus(long bookingId, String status) {
		String sql = "UPDATE booking SET status=? WHERE booking_id=?";
		jdbcTemplate.update(sql, status, bookingId);
	}

	@Override
	public List<Booking> getBookingsByUserId(long userId) {
		String sql = "SELECT b.booking_id, b.journey_date, b.seats, b.status, b.booking_date, "
				+ "f.flight_number, f.flight_id " + "FROM booking b " + "JOIN flight f ON b.flight_id = f.flight_id "
				+ "WHERE b.user_id = ? " + "ORDER BY b.booking_date DESC";

		return jdbcTemplate.query(sql, new BookingRowMapper(), userId);
	}

	@Override
	public boolean cancelBooking(long bookingId) {
		try {
			String sql = "SELECT b.booking_id, b.journey_date, b.seats, b.status, b.booking_date, "
					+ "f.flight_number, f.flight_id " + "FROM booking b "
					+ "JOIN flight f ON b.flight_id = f.flight_id "
					+ "WHERE b.booking_id = ? AND b.status = 'CONFIRMED'";

			Booking booking = jdbcTemplate.queryForObject(sql, new BookingRowMapper(), bookingId);

			if (booking == null) {
				return false;
			}

			String updateBookingSql = "UPDATE booking SET status = 'CANCELLED' WHERE booking_id = ?";
			jdbcTemplate.update(updateBookingSql, bookingId);

			return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	@Override
	public Booking getBookingWithFlightDetails(long bookingId) {
		String sql = "SELECT b.booking_id, b.journey_date, b.seats, b.status, b.booking_date, "
				+ "f.flight_number, f.flight_id, f.source, f.destination, f.departure_time, f.arrival_time "
				+ "FROM booking b " + "JOIN flight f ON b.flight_id = f.flight_id " + "WHERE b.booking_id = ?";

		try {
			return jdbcTemplate.queryForObject(sql, new BookingWithFlightDetailsRowMapper(), bookingId);
		} catch (Exception e) {
			return null;
		}
	}

	@Override
	public List<Passenger> getPassengersByBookingId(long bookingId) {
		String sql = "SELECT pnr_no, passenger_name, age, gender, seat_no " + "FROM ticket "
				+ "WHERE booking_id = ? " + "ORDER BY pnr_no";

		return jdbcTemplate.query(sql,new PassengerRowMapper(), bookingId);
	}

	@Override
	public long getUserIdByBookingId(long bookingId) {
	    String sql = "SELECT user_id FROM booking WHERE booking_id = ?";
	    try {
	        return jdbcTemplate.queryForObject(sql, Long.class, bookingId);
	    } catch (Exception e) {
	        return -1;
	    }
	}

}

