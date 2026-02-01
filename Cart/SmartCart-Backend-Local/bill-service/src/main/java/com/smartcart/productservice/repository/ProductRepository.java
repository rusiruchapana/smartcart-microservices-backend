package com.smartcart.productservice.repository;

import com.smartcart.productservice.model.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    Optional<Product> findByRfidTag(String rfidTag);

    boolean existsByRfidTag(String rfidTag);
}
