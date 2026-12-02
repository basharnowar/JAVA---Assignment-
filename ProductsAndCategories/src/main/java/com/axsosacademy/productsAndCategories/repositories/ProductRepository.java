package com.axsosacademy.productsAndCategories.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;

public interface ProductRepository extends CrudRepository<Product, Long>{
	
	 // Retrieves a list of all categories for a particular product
    List<Product> findAllBycategories(Category category);
    
    
    // Retrieves a list of any categories a particular product
    // does not belong to.
    List<Product> findBycategoriesNotContains(Category category);
	
}
