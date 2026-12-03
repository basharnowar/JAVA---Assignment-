package com.bashar.bookclub.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.bashar.bookclub.model.Book;
import com.bashar.bookclub.services.BookService;
import com.bashar.bookclub.services.UserService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class BookController {
	
	private final BookService bookService;
	private final UserService userService;
	
	
	public BookController(BookService bookService, UserService userService) {
		this.bookService = bookService;
		this.userService = userService;
	}
	
	@GetMapping("/addbook")
	public String addBook(@ModelAttribute("book")Book book, Model model) {
		return "addbook.jsp";
	}
	
	@PostMapping("/addbook")
	public String create(@Valid @ModelAttribute("book") Book book, BindingResult result, HttpSession session) {
		if (result.hasErrors()) {
			return "addbook.jsp";
		}
		Long userId = (Long) session.getAttribute("userId");
		book.setUser(userService.findById(userId));
		bookService.createBook(book);
		return "redirect:/home";
	}
	
	@GetMapping("/books/{id}")
	public String detail(@PathVariable("id") Long id, Model model) {
		model.addAttribute("book", bookService.findBook(id));
		return "details.jsp";
	}
	
	@GetMapping("/books/{id}/edit")
	public String edit(@PathVariable("id") Long id, Model model) {
		model.addAttribute("book", bookService.findBook(id));
		return "edit.jsp";
	}
	
	@PutMapping("/books/{id}")
	public String update(@PathVariable("id") Long id, @Valid @ModelAttribute("book") Book book, BindingResult result, HttpSession session) {
		if (result.hasErrors()) {
			return "edit.jsp";
		}
		Long userId = (Long) session.getAttribute("userId");
		Book user = bookService.findBook(id);
		if (user == null || !user.getUser().getId().equals(userId)) {
			return "redirect:/home";
		}
		
		
		book.setUser(user.getUser());
		bookService.updateBook(book);
		return "redirect:/home";
	}
	
	@DeleteMapping("/books/{id}")
	public String destroy(@PathVariable("id") Long id, HttpSession session) {
		Long userId = (Long) session.getAttribute("userId");
		Book user = bookService.findBook(id);
		if (user == null || !user.getUser().getId().equals(userId)) {
			return "redirect:/home";
		}
		
		bookService.deleteBook(id);
		return "redirect:/home";
	}
	
	
	

}
