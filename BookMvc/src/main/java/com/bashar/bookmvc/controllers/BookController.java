package com.bashar.bookmvc.controllers;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import com.bashar.bookmvc.models.BookModels;
import com.bashar.bookmvc.services.BookServices;

import jakarta.validation.Valid;

@Controller
public class BookController {

	
	private final BookServices bookService;

	public BookController(BookServices bookService) {
		this.bookService = bookService;
	}

	@GetMapping("/books")
	public String index(Model model) {
		model.addAttribute("books", bookService.allBooks());
		return "index.jsp";
	}

	@GetMapping("/books/new")
	public String newBook(@ModelAttribute("book") BookModels book) {
		return "new.jsp";
	}

	@PostMapping("/books")
	public String create(@Valid @ModelAttribute("book") BookModels book, BindingResult result) {
		if (result.hasErrors()) {
			return "new.jsp";
		}
		bookService.createBook(book);
		return "redirect:/books";
	}

	@GetMapping("/books/{id}/edit")
	public String edit(@PathVariable("id") Long id, Model model) {
		model.addAttribute("book", bookService.findBook(id));
		return "edit.jsp";
	}

	
	@PutMapping("/books/{id}")
	public String update(@Valid @ModelAttribute("book") BookModels book, BindingResult result) {
		if (result.hasErrors()) {
			return "edit.jsp";
		}
		bookService.updateBook(book);
		return "redirect:/books";
	}

	@DeleteMapping("/books/{id}")
	public String destroy(@PathVariable("id") Long id) {
		bookService.deleteBook(id);
		return "redirect:/books";
	}
	
	
	@GetMapping("/books/{id}")
	public String show(@PathVariable("id") Long id, Model model) {
		model.addAttribute("book", bookService.findBook(id));
		return "show.jsp";
	}
}
