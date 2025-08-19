package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.service.UserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Collections;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Controller
@CrossOrigin(origins = "*")
public class LoginController {

    private static final Logger logger = LoggerFactory.getLogger(LoginController.class);

    private final UserService userService;
    private final PasswordEncoder passwordEncoder;

    @Autowired
    public LoginController(UserService userService, PasswordEncoder passwordEncoder) {
        this.userService = userService;
        this.passwordEncoder = passwordEncoder;
        logger.info("LoginController initialized with dependencies");
    }

    /**
     * Handles login requests for both AJAX and traditional form submissions
     */
    @PostMapping("/api/login")
    @ResponseBody
    public Object login(
            @RequestParam String userNameOrEmail,
            @RequestParam String password,
            HttpServletRequest request,
            RedirectAttributes redirectAttributes) {
        
        boolean isInternalCall = redirectAttributes == null;

        logger.info("Login attempt for user: {}", userNameOrEmail);

        boolean isAjaxRequest = "XMLHttpRequest".equals(request.getHeader("X-Requested-With"));

        // Validate input
        if (userNameOrEmail == null || password == null || userNameOrEmail.isEmpty() || password.isEmpty()) {
            logger.warn("Login failed: Empty username or password");
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", "Please provide both username and password");
            return ResponseEntity.badRequest().body(response);
        }

        try {
            // Try to find the user by username or email
            Optional<User> userOpt = userService.findUserByUsername(userNameOrEmail);

            // If not found, try by email
            if (userOpt.isEmpty()) {
                userOpt = userService.findUserByEmail(userNameOrEmail);
            }

            // If user is found, check the password
            if (userOpt.isPresent()) {
                User user = userOpt.get();

                // Check if the password matches
                if (passwordEncoder.matches(password, user.getHashedPassword())) {
                    // Authentication successful
                    logger.info("Login successful for user: {}", userNameOrEmail);

                    // Create a session for the user
                    HttpSession session = request.getSession(true);
                    session.setAttribute("userId", user.getId().toString());
                    session.setAttribute("username", user.getUsername());
                    session.setAttribute("userType", user.getUserType());
                    session.setAttribute("firstName", user.getFirstName());
                    session.setAttribute("lastName", user.getLastName());
                    session.setAttribute("authenticated", true);
                    
                    // Set up Spring Security context
                    Authentication auth = new UsernamePasswordAuthenticationToken(
                        user.getUsername(), 
                        null, 
                        Collections.singletonList(new SimpleGrantedAuthority(user.getUserType()))
                    );
                    SecurityContextHolder.getContext().setAuthentication(auth);
                    logger.info("Set Spring Security context for user: {} with role: {}", user.getUsername(), user.getUserType());

                    // Return success response
                    Map<String, Object> response = new HashMap<>();
                    response.put("success", true);
                    response.put("message", "Login successful");
                    response.put("redirect", request.getContextPath() + "/index");
                    response.put("userType", user.getUserType());
                    response.put("username", user.getUsername());
                    return ResponseEntity.ok(response);
                } else {
                    // Password doesn't match
                    logger.warn("Login failed for user {}: Invalid password", userNameOrEmail);
                    Map<String, Object> response = new HashMap<>();
                    response.put("success", false);
                    response.put("message", "Check your credentials and try again");
                    return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(response);
                }
            } else {
                // User not found
                logger.warn("Login failed: User not found: {}", userNameOrEmail);
                Map<String, Object> response = new HashMap<>();
                response.put("success", false);
                response.put("message", "Invalid username or password");
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(response);
            }
        } catch (Exception e) {
            // Handle any exceptions
            logger.error("Error during login for user {}: {}", userNameOrEmail, e.getMessage(), e);
            if (isAjaxRequest) {
                Map<String, Object> response = new HashMap<>();
                response.put("success", false);
                response.put("message", "An error occurred during login");
                return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
            } else {
                redirectAttributes.addFlashAttribute("error", "An error occurred during login");
                return "redirect:/login";
            }
        }
    }
}