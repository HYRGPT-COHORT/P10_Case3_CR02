package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.deloitte.dto.PassengerDto;
import com.deloitte.model.User;
import com.deloitte.service.PassengerService;

@Controller
@RequestMapping("/passenger")
public class PassengerController {
	@Autowired
	private PassengerService passengerService;

	@GetMapping("/add")
	public String show(@RequestParam("bookingId") long bookingId, Model model, HttpSession session) {

		
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		if (!passengerService.isBookingOwnedByUser(bookingId, user.getUserId())) {
			return "redirect:/home";
		}

		if (passengerService.areAllPassengersAdded(bookingId)) {
			return "redirect:/booking/confirm?bookingId=" + bookingId;
		}

		int total = passengerService.getTotalSeats(bookingId);
		int done = passengerService.getPassengersAdded(bookingId);
		int current = done + 1;

		model.addAttribute("bookingId", bookingId);
		model.addAttribute("currentIndex", current);
		model.addAttribute("totalPassengers", total);
		model.addAttribute("remainingPassengers", total - current);
		model.addAttribute("passengerForm", new PassengerDto());

		return "addPassenger";
	}

	@PostMapping("/add")
	public String submit(@RequestParam("bookingId") long bookingId,
			@Valid @ModelAttribute("passengerForm") PassengerDto passengerDto, BindingResult br, Model model,
			HttpSession session) {

		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		if (!passengerService.isBookingOwnedByUser(bookingId, user.getUserId())) {
			return "redirect:/home";
		}

		if (!br.hasFieldErrors("gender")) {
			if (!passengerService.isValidGender(passengerDto.getGender())) {
				br.addError(new FieldError("passengerForm", "gender", "Select a valid gender"));
			}
		}

		if (br.hasErrors()) {
			int total = passengerService.getTotalSeats(bookingId);
			int done = passengerService.getPassengersAdded(bookingId);
			int current = done + 1;

			model.addAttribute("bookingId", bookingId);
			model.addAttribute("currentIndex", current);
			model.addAttribute("totalPassengers", total);
			model.addAttribute("remainingPassengers", total - current);

			return "addPassenger";
		}

		boolean needMorePassengers = passengerService.addPassenger(bookingId, passengerDto);

		if (needMorePassengers) {
			return "redirect:/passenger/add?bookingId=" + bookingId;
		}

		return "redirect:/booking/confirm?bookingId=" + bookingId;
	}
}
