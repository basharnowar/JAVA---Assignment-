package com.axsosacademy.productsAndCategories.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;

@Repository
public interface CategoriesRepository extends CrudRepository<Category, Long> {
	
	 // Retrieves a list of all categories for a particular product
    List<Category> findAllByProducts(Product product);
    
    
    // Retrieves a list of any categories a particular product
    // does not belong to.
    List<Category> findByProductsNotContains(Product product);
	
}
