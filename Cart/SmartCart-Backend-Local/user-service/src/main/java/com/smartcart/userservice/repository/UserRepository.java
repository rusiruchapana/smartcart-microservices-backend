package com.smartcart.userservice.repository;

import com.smartcart.userservice.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByEmail(String email);

    Optional<User> findByRfidTag(String rfidTag);

    boolean existsByEmail(String email);

    boolean existsByRfidTag(String rfidTag);
}
