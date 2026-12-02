package com.axsosacademy.productsAndCategories.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;
import com.axsosacademy.productsAndCategories.repositories.CategoriesRepository;

@Service
public class CategoryService {
	
	private final CategoriesRepository cateRepo;
	
	public CategoryService(CategoriesRepository cateRepo) {
		this.cateRepo = cateRepo;
	}
	
	public Category createCategory(Category category) {
		return cateRepo.save(category);
	}
	
	public List<Category> allCategory() {
		return (List<Category>) cateRepo.findAll();
	}
	
	public Category findCategory(Long id) {
	    Optional<Category> optionalProduct = cateRepo.findById(id);
	    return optionalProduct.orElse(null);
	}
	
	public List<Category> findByProduct(Product product) {
	    return cateRepo.findByProductsNotContains(product);
	}
	
	public void addProduct(Product product, Category category) {
		product.getCategories().add(category);
		cateRepo.save(category);
	}
	
	

}
