package com.smartcart.productservice.service;

import com.smartcart.productservice.model.Product;
import com.smartcart.productservice.repository.ProductRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public Product createProduct(Product product) {
        if (product.getRfidTag() != null && productRepository.existsByRfidTag(product.getRfidTag())) {
            throw new RuntimeException("Product with this RFID tag already exists");
        }
        return productRepository.save(product);
    }

    public Product getProductById(Long id) {
        return productRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Product not found"));
    }

    public Product getProductByRfidTag(String rfidTag) {
        return productRepository.findByRfidTag(rfidTag)
                .orElseThrow(() -> new RuntimeException("Product not found with RFID: " + rfidTag));
    }

    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    public Product updateProduct(Long id, Product product) {
        Product existingProduct = getProductById(id);
        existingProduct.setName(product.getName());
        existingProduct.setDescription(product.getDescription());
        existingProduct.setPrice(product.getPrice());
        existingProduct.setStockQuantity(product.getStockQuantity());
        existingProduct.setImageUrl(product.getImageUrl());
        if (product.getRfidTag() != null) {
            existingProduct.setRfidTag(product.getRfidTag());
        }
        return productRepository.save(existingProduct);
    }

    public void deleteProduct(Long id) {
        productRepository.deleteById(id);
    }
}
