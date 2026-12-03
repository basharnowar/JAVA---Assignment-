package com.bashar.bookclub.controllers;


import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import com.bashar.bookclub.model.Book;
import com.bashar.bookclub.model.LoginUser;
import com.bashar.bookclub.model.User;
import com.bashar.bookclub.services.BookService;
import com.bashar.bookclub.services.UserService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class UserController {

	private final UserService userServ;
	private final BookService bookService;
	

	public UserController(UserService userServ, BookService bookService) {
		this.userServ = userServ;
		this.bookService = bookService;
	}

	@GetMapping("/")
	public String index(Model model) {
		
		model.addAttribute("newUser", new User());
		model.addAttribute("newLogin", new LoginUser());
		return "index.jsp";
	}

	@PostMapping("/register")
	public String register(@Valid @ModelAttribute("newUser") User newUser,
			BindingResult result, Model model, HttpSession session) {

		User user = userServ.register(newUser, result);

		if (result.hasErrors()) {
			
			model.addAttribute("newLogin", new LoginUser());
			return "index.jsp";
		}

		
		session.setAttribute("userId", user.getId());
		return "redirect:/home";
	}

	@PostMapping("/login")
	public String login(@Valid @ModelAttribute("newLogin") LoginUser newLogin,
			BindingResult result, Model model, HttpSession session) {

		User user = userServ.login(newLogin, result);

		if (result.hasErrors()) {
			model.addAttribute("newUser", new User());
			return "index.jsp";
		}

		session.setAttribute("userId", user.getId());
		return "redirect:/home";
	}

	@GetMapping("/home")
	public String home(Model model, HttpSession session, @ModelAttribute("book") Book book) {

		
		Long userId = (Long) session.getAttribute("userId");
		if (userId == null) {
			return "redirect:/";
		}
		model.addAttribute("book", bookService.allBooks());
		model.addAttribute("user", userServ.findById(userId));
		return "home.jsp";
	}
	
	

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate(); 
		return "redirect:/";
	}
}
