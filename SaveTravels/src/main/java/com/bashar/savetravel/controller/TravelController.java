package com.bashar.savetravel.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.bashar.savetravel.model.Travel;
import com.bashar.savetravel.service.TravelService;

import jakarta.validation.Valid;

@Controller
public class TravelController {

	private final TravelService travelService;
	
	public TravelController(TravelService travelService) {
		this.travelService = travelService;
	}
	
	@GetMapping("/")
	public String travel(@ModelAttribute("travel") Travel travel, Model model) {
		model.addAttribute("travels", travelService.allTravels());
		return "travel.jsp";
	}
	
	@PostMapping("/")
	public String addTravel(@Valid @ModelAttribute("travel") Travel travel, BindingResult result, Model model ) {
		if(result.hasErrors()) {
			model.addAttribute("travels", travelService.allTravels());
			return "travel.jsp";
		}
		travelService.createTravel(travel);
		return "redirect:/";
	}
	
	@GetMapping("/travels/{id}")
	public String show(@PathVariable("id") Long id, Model model) {
		model.addAttribute("travel", travelService.findTravel(id));
		return "show.jsp";
	}
	
	@GetMapping("/travels/{id}/edit")
	public String edit(@PathVariable("id") Long id, Model model) {
		Travel travel = travelService.findTravel(id);
		model.addAttribute("travel", travel);
		return "edit.jsp";
	}
	
	@PutMapping("/travels/{id}/edit")
	public String update(@PathVariable("id") Long id,
	                     @Valid @ModelAttribute("travel") Travel travel,
	                     BindingResult result) {
	    if (result.hasErrors()) {
	        return "edit.jsp";
	    }
	    travelService.updateTravel(travel);
	    return "redirect:/";
	}
	
	@DeleteMapping("/travels/{id}")
	public String destroy(@PathVariable("id") Long id) {
		travelService.deleteTravel(id);
		return "redirect:/";
	}
}
