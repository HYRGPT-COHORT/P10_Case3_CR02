package com.deloitte.dto;

import java.time.LocalDate;

import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Component;

@Component
public class BookFlightDto {

	@NotBlank(message = "Journey date is required")
	private String journeyDate;

	@NotNull(message = "Number of passengers is required")
	@Min(value = 1, message = "Passengers must be at least 1")
	private int passengers;

	public String getJourneyDate() {
		return journeyDate;
	}

	public void setJourneyDate(String journeyDate) {
		this.journeyDate = journeyDate;
	}

	public int getPassengers() {
		return passengers;
	}

	public void setPassengers(int passengers) {
		this.passengers = passengers;
	}

}

