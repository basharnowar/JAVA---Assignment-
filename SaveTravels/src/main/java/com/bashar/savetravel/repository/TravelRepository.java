package com.bashar.savetravel.repository;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.bashar.savetravel.model.Travel;

@Repository
public interface TravelRepository extends CrudRepository <Travel, Long>{

}
