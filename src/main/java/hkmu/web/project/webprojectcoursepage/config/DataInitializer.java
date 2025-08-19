package hkmu.web.project.webprojectcoursepage.config;

import hkmu.web.project.webprojectcoursepage.model.*;
import hkmu.web.project.webprojectcoursepage.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.UUID;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private PollRepository pollRepository;
    
    // Add other repositories as needed

    @Override
    public void run(String... args) {
        // Only add data if the database is empty
        if (userRepository.count() == 0) {
            // Create admin user
            User admin = new User();
            admin.setId(UUID.randomUUID());
            admin.setUsername("admin");
            admin.setUserType("admin");
            admin.setFirstName("Admin");
            admin.setLastName("User");
            admin.setHashedPassword("admin123"); // In real app, hash this password
            admin.setEmail("admin@example.com");
            userRepository.save(admin);
            
            // Add more initial data as needed
        }
    }
}
