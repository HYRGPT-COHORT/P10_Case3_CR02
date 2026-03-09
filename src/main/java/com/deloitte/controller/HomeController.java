package com.deloitte.controller;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.deloitte.model.User;

@Controller
@RequestMapping("")
public class HomeController {

	@RequestMapping({ "/", "/home" })
	public String homePageHandler() {
		return "home";
	}

	@GetMapping("/dashboard")
	public String showDashboard(HttpSession session) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");

		if (user == null) {
			return "redirect:/auth/login";
		}

		return "userDashboard";

	}


}
