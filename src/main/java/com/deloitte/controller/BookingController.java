package com.deloitte.controller;

import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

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
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.deloitte.dto.BookFlightDto;
import com.deloitte.model.Booking;
import com.deloitte.model.Passenger;
import com.deloitte.model.User;
import com.deloitte.service.BookingService;

@Controller
@RequestMapping("/booking")
public class BookingController {

	@Autowired
	private BookingService bookingService;

	@GetMapping("/new")
	public String show(@RequestParam("flightId") long flightId, Model model, HttpSession session) {

		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		LocalDate defaultDate = LocalDate.now();

		
		model.addAttribute("flightId", flightId);
		model.addAttribute("flightNumber", bookingService.getFlightNumber(flightId));
		model.addAttribute("availableSeats", bookingService.getAvailableSeats(flightId, defaultDate));

		
		BookFlightDto bookFlightDto = new BookFlightDto();
		bookFlightDto.setJourneyDate(defaultDate.toString());
		model.addAttribute("bookFlightForm", bookFlightDto);

		return "bookFlight";
	}

	@PostMapping("/new")
	public String submit(@RequestParam("flightId") long flightId,
			@Valid @ModelAttribute("bookFlightForm") BookFlightDto bookFlightDto, BindingResult br, Model model,
			HttpSession session) {

	
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		LocalDate journeyDate = null;
		if (!br.hasFieldErrors("journeyDate")) {
			String dateError = bookingService.validateJourneyDate(bookFlightDto.getJourneyDate());
			if (dateError != null) {
				br.addError(new FieldError("bookFlightForm", "journeyDate", dateError));
			} else {
				try {
					journeyDate = LocalDate.parse(bookFlightDto.getJourneyDate());
				} catch (DateTimeParseException ex) {
					journeyDate = LocalDate.now();
				}
			}
		}

		if (journeyDate == null) {
			journeyDate = LocalDate.now();
		}

		int available = bookingService.getAvailableSeats(flightId, journeyDate);
		model.addAttribute("flightId", flightId);
		model.addAttribute("flightNumber", bookingService.getFlightNumber(flightId));
		model.addAttribute("availableSeats", available);

		if (br.hasErrors()) {
			return "bookFlight";
		}

		int passengers = bookFlightDto.getPassengers();
		String passengerError = bookingService.validatePassengerCount(passengers, available);
		if (passengerError != null) {
			br.addError(new FieldError("bookFlightForm", "passengers", passengerError));
			return "bookFlight";
		}

		long bookingId = bookingService.book(user.getUserId(), flightId, journeyDate, passengers);

		if (bookingId == -1L) {
			int refreshed = bookingService.getAvailableSeats(flightId, journeyDate);
			model.addAttribute("availableSeats", refreshed);
			br.addError(new FieldError("bookFlightForm", "passengers",
					"Seats just got filled. Now available: " + refreshed));
			return "bookFlight";
		}

		return "redirect:/passenger/add?bookingId=" + bookingId;
	}

	@GetMapping("/confirm")
	public String showConfirmation(@RequestParam("bookingId") long bookingId, Model model, HttpSession session) {

		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		if (!bookingService.isBookingOwnedByUser(bookingId, user.getUserId())) {
			return "redirect:/home";
		}

		model.addAttribute("bookingId", bookingId);
		return "bookingConfirmation";
	}

	@GetMapping("/mybookings")
	public String showMyBookings(HttpSession session, Model model) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		List<Booking> bookings = bookingService.getUserBookings(user.getUserId());
		model.addAttribute("bookings", bookings);

		return "myBookings";
	}

	@PostMapping("/cancel")
	public String cancelBooking(@RequestParam("bookingId") long bookingId, HttpSession session,
			RedirectAttributes redirectAttributes) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		if (!bookingService.isBookingOwnedByUser(bookingId, user.getUserId())) {
			redirectAttributes.addFlashAttribute("error", "Unauthorized access");
			return "redirect:/booking/mybookings";
		}

		boolean success = bookingService.cancelBooking(bookingId);

		if (success) {
			redirectAttributes.addFlashAttribute("message", "Booking cancelled successfully");
		} else {
			redirectAttributes.addFlashAttribute("error",
					"Failed to cancel booking. Booking may already be cancelled.");
		}

		return "redirect:/booking/mybookings";
	}

	@GetMapping("/ticket")
	public String viewTicket(@RequestParam("bookingId") long bookingId, HttpSession session, Model model) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null) {
			return "redirect:/auth/login";
		}

		if (!bookingService.isBookingOwnedByUser(bookingId, user.getUserId())) {
			return "redirect:/booking/mybookings";
		}

		Booking booking = bookingService.getBookingWithFlightDetails(bookingId);
		if (booking == null) {
			return "redirect:/booking/mybookings";
		}

		List<Passenger> passengers = bookingService.getPassengersByBooking(bookingId);

		model.addAttribute("booking", booking);
		model.addAttribute("passengers", passengers);

		return "ticket";
	}
}
