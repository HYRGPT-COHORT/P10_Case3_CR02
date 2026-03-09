package com.deloitte.model;

import java.time.LocalDate;

public class FlightWithBookingStats extends Flight {
	private LocalDate journeyDate;
	private int totalBookings;
	private int totalSeatsBooked;
	private double totalRevenue;

	public LocalDate getJourneyDate() {
		return journeyDate;
	}

	public void setJourneyDate(LocalDate journeyDate) {
		this.journeyDate = journeyDate;
	}

	public int getTotalBookings() {
		return totalBookings;
	}

	public void setTotalBookings(int totalBookings) {
		this.totalBookings = totalBookings;
	}

	public int getTotalSeatsBooked() {
		return totalSeatsBooked;
	}

	public void setTotalSeatsBooked(int totalSeatsBooked) {
		this.totalSeatsBooked = totalSeatsBooked;
	}

	public double getTotalRevenue() {
		return totalRevenue;
	}

	public void setTotalRevenue(double totalRevenue) {
		this.totalRevenue = totalRevenue;
	}

}
