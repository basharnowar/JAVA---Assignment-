package com.bashar.savetravel.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.bashar.savetravel.model.Travel;
import com.bashar.savetravel.repository.TravelRepository;

@Service
public class TravelService {
	
	private final TravelRepository travelRepo;
	
	public TravelService(TravelRepository travelRepo) {
		this.travelRepo = travelRepo;
	}
	
	public List<Travel> allTravels(){
		return (List<Travel>) travelRepo.findAll();
	}
	
	public Travel createTravel(Travel travel) {
		return travelRepo.save(travel);
	}
	
	public Travel findTravel(Long id) {
	    Optional<Travel> optionalTravel = travelRepo.findById(id);
	    return optionalTravel.orElse(null);
	}
	
	public Travel updateTravel(Travel travel) {
	    return travelRepo.save(travel);
	}
	
	public void deleteTravel(Long id) {
		travelRepo.deleteById(id);
	}

}
