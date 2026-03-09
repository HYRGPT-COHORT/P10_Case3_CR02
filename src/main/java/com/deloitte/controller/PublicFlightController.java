package com.deloitte.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;

import java.util.List;

@Controller
public class PublicFlightController {
  @Autowired
  FlightService flightService;


  @PostMapping("/public/flights")
  public String searchAndRedirect(@RequestParam String source,
                                  @RequestParam String destination,
                                  RedirectAttributes ra) {
    ra.addAttribute("source", source);
    ra.addAttribute("destination", destination);
    return "redirect:/public/flights";
  }

  @GetMapping("/public/flights")
  public String listFlights(@RequestParam String source,
                            @RequestParam String destination,
                            Model model) {

    List<Flight> flights = flightService.searchByRoute(source, destination);

    model.addAttribute("flights", flights);
    model.addAttribute("source", source);
    model.addAttribute("destination", destination);
    return "flight-list"; 
  }
}

