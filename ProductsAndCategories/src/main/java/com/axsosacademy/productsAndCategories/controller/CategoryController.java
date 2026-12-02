package com.axsosacademy.productsAndCategories.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.axsosacademy.productsAndCategories.models.Category;
import com.axsosacademy.productsAndCategories.models.Product;
import com.axsosacademy.productsAndCategories.services.CategoryService;
import com.axsosacademy.productsAndCategories.services.ProductService;

import jakarta.validation.Valid;

@Controller
public class CategoryController {
	
	private final CategoryService categoryService;
	private final ProductService productService;
	
	
	
	public CategoryController(CategoryService categoryService, ProductService productService) {
		this.categoryService = categoryService;
		this.productService = productService;
	}
	
	@GetMapping("/addcategory")
	public String addCategory(Model model, @ModelAttribute("category") Category category) {
		return "category.jsp";
		}
	
	@PostMapping("/addcategory")
	public String createProduct(
			@Valid @ModelAttribute("category")Category category, 
			BindingResult result, 
			Model model) {
		if(result.hasErrors()) {
			return "category.jsp";
		} else {		
		model.addAttribute("categories", categoryService.createCategory(category));
		return "redirect:/";
		}

	}
	
	@GetMapping("/categorydetails/{id}")
	public String categoryDetails(@PathVariable("id") Long id, Model model) {
		Category category = categoryService.findCategory(id);
		model.addAttribute("category", category);
		model.addAttribute("notInProducts", productService.findByCategory(category));
		return "product_category.jsp";
	}

	@PostMapping("/categorydetails/{id}")
	public String addProductToCategory(@PathVariable("id") Long id,
			@RequestParam("productId") Long productId) {
		Category category = categoryService.findCategory(id);
		Product product = productService.findProduct(productId);
		productService.addCategory(product, category);
		return "redirect:/categorydetails/" + id;
	}
}