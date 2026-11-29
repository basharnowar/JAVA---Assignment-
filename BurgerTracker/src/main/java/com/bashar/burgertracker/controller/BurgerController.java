package com.bashar.burgertracker.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.bashar.burgertracker.model.Burger;
import com.bashar.burgertracker.service.BurgerService;

import jakarta.validation.Valid;

@Controller
public class BurgerController {
	
	private final BurgerService burgerService;
	
	public BurgerController(BurgerService burgerService) {
		this.burgerService = burgerService;
	}
	
	@GetMapping("/")
	public String burger(@ModelAttribute("burger") Burger burger, Model model) {
		model.addAttribute("burgers", burgerService.allBurger());
		
		return "index.jsp";
	}
	
	@PostMapping("/")
	public String addBurger(@Valid @ModelAttribute("burger") Burger burger, BindingResult result, Model model) {
		if(result.hasErrors()) {
			model.addAttribute("burgers", burgerService.allBurger());
			return "index.jsp";
		}
		
		burgerService.createBurger(burger);
		
		
		return "redirect:/";
	}

}
