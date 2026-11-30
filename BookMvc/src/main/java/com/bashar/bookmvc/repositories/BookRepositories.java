package com.bashar.bookmvc.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.bashar.bookmvc.models.BookModels;

@Repository
public interface BookRepositories extends CrudRepository<BookModels, Long> {

	List<BookModels> findAll();

	List<BookModels> findByDescriptionContaining(String search);

	Long countByTitleContaining(String search);
}
