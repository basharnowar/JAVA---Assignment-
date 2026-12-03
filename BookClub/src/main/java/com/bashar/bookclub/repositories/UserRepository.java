package com.bashar.bookclub.repositories;

import java.util.Optional;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.bashar.bookclub.model.User;



@Repository
public interface UserRepository extends CrudRepository <User, Long>{
	
	Optional<User> findByEmail(String email);


}
