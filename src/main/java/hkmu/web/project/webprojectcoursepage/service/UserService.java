package hkmu.web.project.webprojectcoursepage.service;

import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@Transactional
public class UserService {
    
    private final UserRepository userRepository;
    
    @Autowired
    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }
    
    public List<User> findAllUsers() {
        return userRepository.findAll();
    }
    
    public Optional<User> findUserById(UUID id) {
        System.out.println("UserService.findUserById called with ID: " + id);
        Optional<User> result = userRepository.findById(id);
        System.out.println("UserService.findUserById result: " + (result.isPresent() ? 
                "User found: " + result.get().getUsername() + " (ID: " + result.get().getId() + ")" : 
                "User not found"));
        return result;
    }
    
    public Optional<User> findUserByUsername(String username) {
        return userRepository.findByUsername(username);
    }
    
    public Optional<User> findUserByEmail(String email) {
        return userRepository.findByEmail(email);
    }
    
    public User saveUser(User user) {
        try {
            System.out.println("Attempting to save user: " + user.getUsername());
            User savedUser = userRepository.save(user);
            System.out.println("Successfully saved user with ID: " + savedUser.getId());
            return savedUser;
        } catch (Exception e) {
            System.err.println("Error saving user: " + e.getMessage());
            e.printStackTrace();
            throw e;
        }
    }

    public void deleteUser(UUID id) {
        if (userRepository.existsById(id)) {
            userRepository.deleteById(id);
        } else {
            throw new RuntimeException("User not found"); // Or handle it differently
        }
    }
    
    public boolean authenticateUser(String username, String password) {
        // Implement authentication logic here
        // This is a placeholder - you would typically hash the password and compare with stored hash
        Optional<User> userOpt = userRepository.findByUsername(username);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            // In a real application, you would use a password encoder to check the password
            return user.getHashedPassword().equals(password);
        }
        return false;
    }
}
