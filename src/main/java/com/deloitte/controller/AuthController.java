package com.deloitte.controller;

import javax.servlet.http.HttpSession;
import javax.validation.Valid;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.deloitte.dto.LoginDto;
import com.deloitte.dto.SignUpDto;
import com.deloitte.model.User;
import com.deloitte.service.UserService;

@Controller
@RequestMapping("/auth")
public class AuthController {
	@Autowired
	UserService userService;

	private static final Logger logger = LoggerFactory.getLogger(AuthController.class);
    
	// Display signup page
	@GetMapping("/signup")
	public String signupPage(Model model) {
		logger.info("Displaying sign-up page");
		model.addAttribute("signUpForm", new SignUpDto());
		return "signup";
	}
    
	// Process signup form submission
	@PostMapping("/signup")
	public String doSignup(@Valid @ModelAttribute("signUpForm") SignUpDto signUpDto, BindingResult br, Model model) {

		logger.info("Sign-up attempt for email: {}", signUpDto.getEmail());
		if (br.hasErrors()) {
			logger.warn("Sign-up validation failed for email: {}", signUpDto.getEmail());
			return "signup";
		}

		boolean created = userService.register(signUpDto.getEmail(), signUpDto.getPassword(), signUpDto.getRole());
		if (!created) {
			logger.warn("Sign-up failed: Email already exists: {}", signUpDto.getEmail());
			model.addAttribute("errorMessage", "Email Already Registered");
			return "signup";
		}
		logger.info("User registered successfully: {} with role: {}", signUpDto.getEmail(), signUpDto.getRole());
		return "redirect:/auth/login";
	}
    
	// Display login page
	@GetMapping("/login")
	public String loginPage(Model model) {
		logger.info("Displaying login page");
		model.addAttribute("loginForm", new LoginDto());
		return "login";
	}
    
	// Process login form submission
	@PostMapping("/login")
	public String doLogin(@Valid @ModelAttribute("loginForm") LoginDto loginDto, BindingResult br, Model model, HttpSession session) {
		logger.info("Login attempt for email: {}", loginDto.getEmail());

		if (br.hasErrors()) {
			logger.warn("Login validation failed for email: {}", loginDto.getEmail());
			return "login";
		}

		User user = userService.authenticate(loginDto.getEmail(), loginDto.getPassword());
		if (user == null) {
			logger.warn("Login failed: Invalid credentials for email: {}", loginDto.getEmail());
			model.addAttribute("errorMessage", "Invalid email or password");
			return "login";
		}

		session.setAttribute("LOGGED_IN_USER", user);
		logger.info("User logged in successfully: {} (ID: {})", user.getEmail(), user.getUserId());
        
		// Redirect based on user role
		String role = user.getRole() == null ? "" : user.getRole().toUpperCase();
		if ("ADMIN".equals(role)) {
			logger.info("Admin user {} redirected to admin dashboard", user.getEmail());
			return "redirect:/admin/dashboard";
		}
		logger.info("Regular user {} redirected to user dashboard", user.getEmail());
		return "redirect:/user/dashboard";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		User user = (User) session.getAttribute("LOGGED_IN_USER"); 
		if (user != null) { 
			logger.info("User logged out: {} (ID: {})", user.getEmail(), user.getUserId()); // ADD THIS
		}
		session.invalidate();
		return "redirect:/home";
	}

}

