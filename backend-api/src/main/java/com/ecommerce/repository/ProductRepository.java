package com.ecommerce.repository;

import com.ecommerce.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {
    List<Product> findByCategory(String category);
    List<Product> findByActive(Boolean active);
    Optional<Product> findBySku(String sku);

    @Query("SELECT p FROM Product p WHERE LOWER(p.name) LIKE LOWER(CONCAT('%', :searchTerm, '%')) AND p.active = true")
    List<Product> searchByName(@Param("searchTerm") String searchTerm);

    @Query("SELECT p FROM Product p WHERE p.category = :category AND p.active = true ORDER BY p.rating DESC")
    List<Product> findByCategoryOrderByRatingDesc(@Param("category") String category);
}
