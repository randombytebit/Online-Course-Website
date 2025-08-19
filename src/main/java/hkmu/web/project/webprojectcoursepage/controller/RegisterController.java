package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.model.Student;
import hkmu.web.project.webprojectcoursepage.repository.StudentRepository;
import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import org.json.simple.JSONObject;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/register")
@CrossOrigin(origins = "*", methods = {RequestMethod.POST, RequestMethod.OPTIONS})
public class RegisterController {

    private static final Logger logger = LoggerFactory.getLogger(RegisterController.class);

    private final UserService userService;
    private final PasswordEncoder passwordEncoder;
    private final StudentRepository studentRepository;
    private final LoginController loginController;

    @Autowired
    public RegisterController(UserService userService, PasswordEncoder passwordEncoder, StudentRepository studentRepository, LoginController loginController) {
        this.userService = userService;
        this.passwordEncoder = passwordEncoder;
        this.studentRepository = studentRepository;
        this.loginController = loginController;
    }

    @PostMapping
    public JSONObject registerUser(HttpServletRequest request, @RequestParam String email,
                                   @RequestParam String firstName,
                                   @RequestParam String lastName,
                                   @RequestParam String username,
                                   @RequestParam String phonenum,
                                   @RequestParam String password,
                                   @RequestParam String confirmPassword) {

        logger.info("Registration attempt for user: {}", username);
        JSONObject jsonResponse = new JSONObject();

        // Validate inputs
        if (email.isEmpty() || firstName.isEmpty() || lastName.isEmpty()
                || username.isEmpty() || phonenum.isEmpty() || password.isEmpty() || confirmPassword.isEmpty()) {
            logger.warn("Missing fields in registration");
            jsonResponse.put("success", false);
            jsonResponse.put("message", "All fields are required");
            return jsonResponse;
        }

        String validationMessage = validatePassword(password, confirmPassword);
        if (!validationMessage.equals("valid")) {
            logger.warn("Password validation failed: {}", validationMessage);
            jsonResponse.put("success", false);
            jsonResponse.put("message", "Password validation failed: " + validationMessage);
            return jsonResponse;
        }

        if (userService.findUserByUsername(username).isPresent()) {
            logger.warn("Username already exists: {}", username);
            jsonResponse.put("success", false);
            jsonResponse.put("message", "Username already exists");
            return jsonResponse;
        }

        if (userService.findUserByEmail(email).isPresent()) {
            logger.warn("Email already exists: {}", email);
            jsonResponse.put("success", false);
            jsonResponse.put("message", "Email already registered");
            return jsonResponse;
        }

        if (!isPhoneNumberValid(phonenum)) {
            logger.warn("Phone number is not valid: {}", phonenum);
            jsonResponse.put("success", false);
            jsonResponse.put("message", "Invalid Phone Number");
            return jsonResponse;
        }

        // Create and save user
        User newUser = new User();
        newUser.setUsername(username);
        newUser.setEmail(email);
        newUser.setFirstName(firstName);
        newUser.setLastName(lastName);
        newUser.setHashedPassword(passwordEncoder.encode(password));
        newUser.setUserType("student");

        try {
            // Create student and associate with user
            Student newStudent = new Student();
            newStudent.setPhoneNumber(phonenum);
            newStudent.setUser(newUser);
            newUser.setStudent(newStudent);

            // Save user with cascading save of student
            User savedUser = userService.saveUser(newUser);
            logger.info("User and student information saved successfully for user: {}", username);
            
            // Automatically log in the user after successful registration
            try {
                // Perform auto-login
                Object loginResponse = loginController.login(username, password, request, null);
                if (loginResponse instanceof ResponseEntity) {
                    ResponseEntity<?> response = (ResponseEntity<?>) loginResponse;
                    if (response.getStatusCode() == HttpStatus.OK) {
                        logger.info("Auto-login successful for newly registered user: {}", username);
                        jsonResponse.put("loginSuccess", true);
                        
                        // Add user details to response
                        JSONObject userObj = new JSONObject();
                        userObj.put("firstName", firstName);
                        userObj.put("lastName", lastName);
                        userObj.put("username", username);
                        jsonResponse.put("user", userObj);
                        
                        if (response.getBody() instanceof Map) {
                            @SuppressWarnings("unchecked")
                            Map<String, Object> loginBody = (Map<String, Object>) response.getBody();
                            jsonResponse.put("userType", loginBody.get("userType"));
                            jsonResponse.put("redirect", loginBody.get("redirect"));
                            jsonResponse.put("message", "Register successful, you are now logged in");
                        }
                    } else {
                        logger.warn("Auto-login failed for newly registered user: {}", username);
                        jsonResponse.put("loginSuccess", false);
                    }
                }
            } catch (Exception loginEx) {
                logger.error("Error during auto-login for newly registered user: {}", loginEx.getMessage());
                jsonResponse.put("loginSuccess", false);
            }
            
        } catch (Exception e) {
            logger.error("Failed to save user/student information: {}", e.getMessage());
            jsonResponse.put("success", false);
            jsonResponse.put("message", "Failed to save registration information");
            return jsonResponse;
        }
        jsonResponse.put("success", true);
        jsonResponse.put("message", "Registration successful");
        
        // Add user details to response
        JSONObject userObj = new JSONObject();
        userObj.put("firstName", firstName);
        userObj.put("lastName", lastName);
        userObj.put("username", username);
        jsonResponse.put("user", userObj);
        
        return jsonResponse;
    }

    private String validatePassword(String password, String confirmPassword) {
        if (!password.equals(confirmPassword)) {
            return "Passwords don't match";
        }
        if (password.length() < 8) {
            return "Password must be at least 8 characters long";
        }
        if (!password.matches(".*[A-Z].*")) {
            return "Password must contain at least one uppercase letter";
        }
        if (!password.matches(".*[a-z].*")) {
            return "Password must contain at least one lowercase letter";
        }
        return "valid";
    }

    private boolean isPhoneNumberValid(String phoneNumber) {
        return phoneNumber.matches("^[245689]\\d{7}$");
    }

}
