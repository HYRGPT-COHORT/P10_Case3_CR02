package com.deloitte.controller;

import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.deloitte.model.User;

@Controller
@RequestMapping("/user")
public class UserController {
	
	@GetMapping("/dashboard")
	public String userDashboard(HttpSession session) {
		User user = (User) session.getAttribute("LOGGED_IN_USER");
		if (user == null || !"USER".equals(user.getRole())) {
			return "redirect:/auth/login";
		}
		return "userDashboard";
	}

}

