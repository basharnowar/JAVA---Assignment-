package com.bashar.bookclub.repositories;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.bashar.bookclub.model.Book;

@Repository
public interface BookRepository extends CrudRepository <Book, Long>{

}
