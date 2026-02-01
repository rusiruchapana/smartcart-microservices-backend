package com.smartcart.userservice.service;

import com.smartcart.userservice.model.User;
import com.smartcart.userservice.repository.UserRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserService {

    private final UserRepository userRepository;

    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    public User createUser(User user) {
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new RuntimeException("Email already exists");
        }
        if (user.getRfidTag() != null && userRepository.existsByRfidTag(user.getRfidTag())) {
            throw new RuntimeException("RFID tag already exists");
        }
        return userRepository.save(user);
    }

    public User getUserById(Long id) {
        return userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found"));
    }

    public User getUserByRfidTag(String rfidTag) {
        return userRepository.findByRfidTag(rfidTag)
                .orElseThrow(() -> new RuntimeException("User not found with RFID: " + rfidTag));
    }

    public List<User> getAllUsers() {
        return userRepository.findAll();
    }

    public User updateUser(Long id, User user) {
        User existingUser = getUserById(id);
        existingUser.setName(user.getName());
        existingUser.setEmail(user.getEmail());
        existingUser.setPhone(user.getPhone());
        if (user.getRfidTag() != null) {
            existingUser.setRfidTag(user.getRfidTag());
        }
        return userRepository.save(existingUser);
    }

    public void deleteUser(Long id) {
        userRepository.deleteById(id);
    }
}
