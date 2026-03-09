package com.deloitte.dto;

import javax.validation.constraints.DecimalMin;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Pattern;

import org.springframework.stereotype.Component;

@Component
public class FlightDto {
	
	private Long id;

	@NotBlank(message = "Flight number is required")
	@Pattern(regexp = "^[A-Z]{2}\\d{3,4}$", 
	         message = "Flight number must be in format: AA123 or AA1234")
	private String flightNumber;

	@NotBlank(message = "Source city is required")
	@Pattern(regexp = "^[a-zA-Z\\s]{2,50}$", 
	         message = "Source city must contain only letters (2-50 characters)")
	private String source;

	@NotBlank(message = "Destination city is required")
	@Pattern(regexp = "^[a-zA-Z\\s]{2,50}$", 
	         message = "Destination city must contain only letters (2-50 characters)")
	private String destination;

	@NotBlank(message = "Departure time is required")
	private String departureTime;

	@NotBlank(message = "Arrival time is required")
	private String arrivalTime;

	@NotNull(message = "Capacity is required")
	@Min(value = 1, message = "Capacity must be at least 1 seat")
	private Integer capacity;

	@NotNull(message = "Price per seat is required")
	@DecimalMin(value = "0.01", message = "Price must be greater than 0")
	private Double pricePerSeat;

	private int availableSeats;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getFlightNumber() {
		return flightNumber;
	}

	public void setFlightNumber(String flightNumber) {
		this.flightNumber = flightNumber;
	}

	public String getSource() {
		return source;
	}

	public void setSource(String source) {
		this.source = source;
	}

	public String getDestination() {
		return destination;
	}

	public void setDestination(String destination) {
		this.destination = destination;
	}

	public String getDepartureTime() {
		return departureTime;
	}

	public void setDepartureTime(String departureTime) {
		this.departureTime = departureTime;
	}

	public String getArrivalTime() {
		return arrivalTime;
	}

	public void setArrivalTime(String arrivalTime) {
		this.arrivalTime = arrivalTime;
	}

	public Integer getCapacity() {
		return capacity;
	}

	public void setCapacity(int capacity) {
		this.capacity = capacity;
	}

	public Double getPricePerSeat() {
		return pricePerSeat;
	}

	public void setPricePerSeat(Double pricePerSeat) {
		this.pricePerSeat = pricePerSeat;
	}

	public int getAvailableSeats() {
		return availableSeats;
	}

	public void setAvailableSeats(int availableSeats) {
		this.availableSeats = availableSeats;
	}
	

}

