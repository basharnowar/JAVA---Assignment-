package com.axsosacademy.productsAndCategories.services;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;
import com.axsosacademy.productsAndCategories.repositories.ProductRepository;

@Service
public class ProductService {
	private final ProductRepository productRepo;
	
	public ProductService(ProductRepository productRepo) {
		this.productRepo = productRepo;
	}
	
	public Product createProduct(Product product) {
		return productRepo.save(product);
	}
	
	public List<Product> allProducts(){
		return (List<Product>) productRepo.findAll();
	}
	
	public Product findProduct(Long id) {
	    Optional<Product> optionalProduct = productRepo.findById(id);
	    return optionalProduct.orElse(null);
	}
	
	
	public List<Product> findByCategory(Category category) {
	    return productRepo.findBycategoriesNotContains(category);
	}
	
	

	public void addCategory(Product product, Category category) {
		product.getCategories().add(category);
		productRepo.save(product);
	}
}
