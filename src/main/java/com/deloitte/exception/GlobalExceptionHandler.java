package com.deloitte.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

import com.deloitte.dto.BookFlightDto;
import com.deloitte.model.Flight;
import com.deloitte.model.User;

@ControllerAdvice
public class GlobalExceptionHandler {

	
	@ExceptionHandler(EmailAlreadyExistsException.class)
	public ModelAndView handleEmailAlreadyExistsException(EmailAlreadyExistsException ex, Model model) {

		ModelAndView mv = new ModelAndView();
		String errorMessage = ex.getMessage();
		mv.addObject("errorMessage", errorMessage);

		if (ex.getSource().equals("signup")) {
			mv.setViewName("signup");
			model.addAttribute("signUpForm", new User());		
		} else if (ex.getSource().equals("updateProfile")) {
			mv.setViewName("userDashboard");
		}

		return mv;
	}


	@ExceptionHandler(InvalidCredentialsException.class)
	public ModelAndView handleInvalidCredentialsException(InvalidCredentialsException ex, Model model) {

		ModelAndView mv = new ModelAndView();
		String errorMessage = ex.getMessage();
		mv.addObject("errorMessage", errorMessage);

		if (ex.getSource().equals("login")) {
			mv.setViewName("login");
			
		}
		model.addAttribute("loginForm", new User());
		return mv;
	}



	@ExceptionHandler(InvalidFlightDataException.class)
	public ModelAndView handleInvalidFlightDataException(InvalidFlightDataException ex, Model model) {

		ModelAndView mv = new ModelAndView();
		String errorMessage = ex.getMessage();
		mv.addObject("errorMessage", errorMessage);

		if (ex.getSource().equals("addFlight")) {
			mv.setViewName("addFlight");
			model.addAttribute("flight", new Flight());
		}

		return mv;
	}




	
}

