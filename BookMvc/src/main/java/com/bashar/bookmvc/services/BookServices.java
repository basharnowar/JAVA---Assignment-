package com.bashar.bookmvc.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.bashar.bookmvc.models.BookModels;
import com.bashar.bookmvc.repositories.BookRepositories;

@Service
public class BookServices {

	private final BookRepositories bookRepository;

	public BookServices(BookRepositories bookRepository) {
		this.bookRepository = bookRepository;
	}

	public List<BookModels> allBooks() {
		return bookRepository.findAll();
	}

	public BookModels createBook(BookModels b) {
		return bookRepository.save(b);
	}

	public BookModels findBook(Long id) {
		Optional<BookModels> optionalBook = bookRepository.findById(id);
		if (optionalBook.isPresent()) {
			return optionalBook.get();
		} else {
			return null;
		}
	}

	
	public BookModels updateBook(BookModels b) {
		return bookRepository.save(b);
	}

	public void deleteBook(Long id) {
		bookRepository.deleteById(id);
	}
}
