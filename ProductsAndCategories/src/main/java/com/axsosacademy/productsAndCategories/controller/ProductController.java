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
public class ProductController {
	private final ProductService productService;
	private final CategoryService categoryService;
	

	public ProductController(ProductService productService, CategoryService categoryService ) {
		this.productService = productService;
		this.categoryService = categoryService;
	}

	@GetMapping("/")
	public String home(Model model, @ModelAttribute("product") Product product, @ModelAttribute("category") Category category) {
		model.addAttribute("categories", categoryService.allCategory());
		model.addAttribute("products", productService.allProducts());
		return "home.jsp";
	}

	@GetMapping("/addproduct")
	public String addProduct(Model model, @ModelAttribute("product") Product product) {
		return "product.jsp";
	}

	@PostMapping("/addproduct")
	public String createProduct(
			@Valid @ModelAttribute("product")Product product, 
			BindingResult result, 
			Model model) {
		if(result.hasErrors()) {
			return "product.jsp";
		} else {		
		model.addAttribute("products", productService.createProduct(product));
		return "redirect:/";
		}
	}
	
	@GetMapping("/productdetails/{id}")
	public String productDetails(@PathVariable("id") Long id, Model model) {
		Product product = productService.findProduct(id);
		model.addAttribute("products", product);
		model.addAttribute("notInCategories", categoryService.findByProduct(product));
		return "category_product.jsp";
	}

	@PostMapping("/productdetails/{id}")
	public String addCategoryToProduct(@PathVariable("id") Long id,
			@RequestParam("categoryId") Long categoryId) {
		Category category = categoryService.findCategory(categoryId);
		Product product = productService.findProduct(id);
		productService.addCategory(product, category);
		return "redirect:/productdetails/" + id;
	}
}
