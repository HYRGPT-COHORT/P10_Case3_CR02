package com.deloitte.dao;

import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.deloitte.dto.FlightDto;
import com.deloitte.mapper.FlightRowMapper;
import com.deloitte.mapper.FlightWithBookingStatsRowMapper;
import com.deloitte.model.Flight;
import com.deloitte.model.FlightWithBookingStats;

@Repository
public class FlightDaoImpl implements FlightDao {

	@Autowired
	JdbcTemplate jdbcTemplate;

	@Override
	public List<Flight> findBySourceAndDestination(String source, String destination) {
		String sql = "SELECT flight_id, flight_number, source, destination,"
				+ "departure_time, arrival_time, capacity, price_per_seat FROM flight "
				+ "WHERE LOWER(TRIM(source)) = LOWER(TRIM(?)) AND LOWER(TRIM(destination)) = LOWER(TRIM(?)) "
				+ "ORDER BY departure_time";

		return jdbcTemplate.query(sql, new FlightRowMapper(), source, destination);
	}

	@Override
	public String getFlightNumber(long flightId) {
		String sql = "SELECT flight_number FROM flight WHERE flight_id=?";
		return jdbcTemplate.queryForObject(sql, String.class, flightId);
	}

	@Override
	public int getCapacity(long flightId) {
		String sql = "SELECT flight_number FROM flight WHERE flight_id = ?";
		int cap = jdbcTemplate.queryForObject(sql, Integer.class, flightId);
		return cap;
	}

	@Override
	public double getPricePerSeat(long flightId) {
		String sql = "SELECT price_per_seat FROM flight WHERE flight_id = ?";
		Double price = jdbcTemplate.queryForObject(sql, Double.class, flightId);
		return price == null ? 0.0 : price;
	}

	@Override
	public int getAvailableSeats(long flightId, LocalDate journeyDate) {
		String sql = "SELECT (f.capacity - COALESCE(SUM(b.seats), 0)) AS available " + "FROM flight f "
				+ "LEFT JOIN booking b ON b.flight_id = f.flight_id " + " AND b.journey_date = ? "
				+ " AND b.status IN ('PENDING','CONFIRMED') " + "WHERE f.flight_id = ? " + "GROUP BY f.capacity";

		Integer available = jdbcTemplate.queryForObject(sql, Integer.class, Date.valueOf(journeyDate), flightId);

		return available == null ? 0 : Math.max(0, available);

	}

	@Override
	public void addFlight(FlightDto flightDto) {
		String sql = "INSERT INTO flight (flight_number, source, destination, departure_time, arrival_time, capacity, price_per_seat) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql, flightDto.getFlightNumber(), flightDto.getSource(), flightDto.getDestination(),
				flightDto.getDepartureTime(), flightDto.getArrivalTime(), flightDto.getCapacity(), flightDto.getPricePerSeat());
	}

	@Override
	public List<FlightWithBookingStats> getUpcomingFlightsWithBookings() {
		String sql = "SELECT f.flight_id, f.flight_number, f.source, f.destination, "
				+ "f.departure_time, f.arrival_time, f.capacity, f.price_per_seat, " + "b.journey_date, "
				+ "COUNT(DISTINCT b.booking_id) as total_bookings, " + "SUM(b.seats) as total_seats_booked, "
				+ "SUM(b.total_price) as total_revenue " + "FROM flight f "
				+ "INNER JOIN booking b ON f.flight_id = b.flight_id " + "WHERE b.journey_date >= CURDATE() "
				+ "GROUP BY f.flight_id, b.journey_date " + "ORDER BY b.journey_date ASC";

		return jdbcTemplate.query(sql, new FlightWithBookingStatsRowMapper());
	}

	@Override
	public List<FlightWithBookingStats> getCompletedFlightsWithBookings() {
		String sql = "SELECT f.flight_id, f.flight_number, f.source, f.destination, "
				+ "f.departure_time, f.arrival_time, f.capacity, f.price_per_seat, " + "b.journey_date, "
				+ "COUNT(DISTINCT b.booking_id) as total_bookings, " + "SUM(b.seats) as total_seats_booked, "
				+ "SUM(b.total_price) as total_revenue " + "FROM flight f "
				+ "INNER JOIN booking b ON f.flight_id = b.flight_id " + "WHERE b.journey_date < CURDATE() "
				+ "GROUP BY f.flight_id, b.journey_date " + "ORDER BY b.journey_date DESC";

		return jdbcTemplate.query(sql, new FlightWithBookingStatsRowMapper());	
	}
	
	@Override
	public boolean existsByFlightNumber(String flightNumber) {
		String sql = "SELECT COUNT(1) FROM flight WHERE LOWER(flight_number) = LOWER(?)";
		int count = jdbcTemplate.queryForObject(sql, Integer.class, flightNumber);
		return count > 0;
	}
	
}

