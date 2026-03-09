package com.deloitte.dto;

import javax.validation.constraints.Max;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;

import org.springframework.stereotype.Component;

@Component
public class PassengerDto {
	@NotBlank(message = "Passenger name is required")
	private String passengerName;

	@NotNull(message = "Age is required")
	@Min(value = 1, message = "Age must be at least 1")
	@Max(value = 120, message = "Age must be 120 or less")
	private int age;

	@NotBlank(message = "Gender is required")
	private String gender; 

	public String getPassengerName() {
		return passengerName;
	}

	public void setPassengerName(String passengerName) {
		this.passengerName = passengerName;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}
}

