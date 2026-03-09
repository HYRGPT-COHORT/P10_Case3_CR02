package com.deloitte.controller;

import java.util.List;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.deloitte.dto.FlightDto;
import com.deloitte.model.Flight;
import com.deloitte.model.FlightWithBookingStats;
import com.deloitte.model.User;
import com.deloitte.service.FlightService;

@Controller
@RequestMapping("/admin")
public class AdminController {

	@Autowired
	private FlightService flightService;
    
	//display the admin dashboard
	@GetMapping("/dashboard")
	public String adminDashboard(HttpSession session) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/auth/login";
		}
		return "adminDashboard";
	}
    // display addFlight page
	@GetMapping("/addflight")
	public String showAddFlightForm(HttpSession session, Model model) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/auth/login";
		}

		model.addAttribute("flight", new FlightDto());

		return "addFlight";
	}
    //add the flights in the database
	@PostMapping("/addflight")
	public String addFlight(@Valid @ModelAttribute("flight") FlightDto flightDto, BindingResult bindingResult,
			RedirectAttributes redirectAttributes, HttpSession session) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/auth/login";
		}

		if (bindingResult.hasErrors()) {
			return "addFlight";
		}

		flightService.addFlight(flightDto);

		session.setAttribute("successMessage", "Flight " + flightDto.getFlightNumber() + " added successfully!");

		return "redirect:/admin/dashboard";
	}
	
    // Admin can view upcoming and completed flights
	@GetMapping("/viewflights")
	public String viewFlights(Model model, HttpSession session) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/auth/login";
		}

		List<FlightWithBookingStats> upcomingFlights = flightService.getUpcomingFlightsWithBookings();
		List<FlightWithBookingStats> completedFlights = flightService.getCompletedFlightsWithBookings();

		model.addAttribute("upcomingFlights", upcomingFlights);
		model.addAttribute("completedFlights", completedFlights);

		return "viewFlights";
	}

}

