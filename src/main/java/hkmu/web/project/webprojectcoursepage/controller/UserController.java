package hkmu.web.project.webprojectcoursepage.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.Optional;

@Controller
public class UserController {
    private final UserService userService;
    private final PasswordEncoder passwordEncoder;

    @Autowired
    public UserController(UserService userService, PasswordEncoder passwordEncoder) {
        this.userService = userService;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping("/user")
    public String user(Model model, HttpSession session) {
    
        List<User> users = userService.findAllUsers();
        
        model.addAttribute("users", users);
        model.addAttribute("activePage", "user");
        model.addAttribute("pageView", "../../WEB-INF/jsp/user.jsp");
        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @GetMapping("/users/{id}")
    @ResponseBody
    public ResponseEntity<?> getUserById(@PathVariable UUID id, HttpSession session) {
        System.out.println("\n==== GET USER REQUEST ====");
        System.out.println("Request URL parameter ID: " + id);
        System.out.println("Request URL parameter ID class: " + id.getClass().getName());
        
        // 獲取當前會話中的用戶 ID 以便進行比較和調試
        String sessionUserId = (String) session.getAttribute("userId");
        System.out.println("Current session user ID: " + sessionUserId);
        
        // 嚴格检查请求 ID 与会话 ID
        if (sessionUserId != null && sessionUserId.equals(id.toString())) {
            System.out.println("WARNING: Requesting data for current logged-in user!");
        } else {
            System.out.println("Requesting data for another user (not logged-in user)");
        }
        
        // 打印所有会话属性以便排查
        System.out.println("All session attributes:");
        java.util.Enumeration<String> attributeNames = session.getAttributeNames();
        while (attributeNames.hasMoreElements()) {
            String name = attributeNames.nextElement();
            System.out.println("  " + name + ": " + session.getAttribute(name));
        }
        
        // 查询数据库
        Optional<User> userOpt = userService.findUserById(id);
        System.out.println("Database query result: " + (userOpt.isPresent() ? "User found" : "User NOT found"));
        
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            System.out.println("User data: ID=" + user.getId() + ", username=" + user.getUsername());
            
            // 确认返回的是正确的用户 ID - 进行严格的字符串比对
            String requestedId = id.toString();
            String foundId = user.getId().toString();
            
            System.out.println("ID comparison:");
            System.out.println("  Requested ID: " + requestedId);
            System.out.println("  Found ID: " + foundId);
            System.out.println("  Equal: " + requestedId.equals(foundId));
            
            if (!requestedId.equals(foundId)) {
                System.err.println("ERROR: ID MISMATCH! Requested " + requestedId + ", but found " + foundId);
                return ResponseEntity.status(500).body(Map.of(
                    "error", "ID mismatch",
                    "message", "The requested user ID does not match the found user ID"
                ));
            }
            
            // Create a map with only the fields we want to expose
            Map<String, Object> userMap = new HashMap<>();
            userMap.put("id", user.getId().toString());
            userMap.put("username", user.getUsername());
            userMap.put("firstName", user.getFirstName());
            userMap.put("lastName", user.getLastName());
            userMap.put("email", user.getEmail());
            userMap.put("userType", user.getUserType());
            
            System.out.println("Returning user data JSON: " + userMap);
            System.out.println("==== END REQUEST ====\n");
            
            return ResponseEntity.ok(userMap);
        } else {
            System.out.println("User with ID " + id + " not found");
            System.out.println("==== END REQUEST ====\n");
            return ResponseEntity.notFound().build();
        }
    }

    @PostMapping("/users/update")
    @ResponseBody
    public ResponseEntity<?> updateUser(
            @RequestParam String id,
            @RequestParam String username,
            @RequestParam String firstName,
            @RequestParam String lastName,
            @RequestParam String email,
            @RequestParam String userType,
            @RequestParam(required = false) Boolean changePassword,
            @RequestParam(required = false) String newPassword) {
        
        try {
            // Convert string ID to UUID
            UUID userId;
            try {
                userId = UUID.fromString(id);
            } catch (IllegalArgumentException e) {
                Map<String, Object> response = new HashMap<>();
                response.put("success", false);
                response.put("message", "Invalid user ID format");
                return ResponseEntity.badRequest().body(response);
            }
            
            Optional<User> userOpt = userService.findUserById(userId);
            if (userOpt.isEmpty()) {
                Map<String, Object> response = new HashMap<>();
                response.put("success", false);
                response.put("message", "User not found with ID: " + id);
                return ResponseEntity.status(404).body(response);
            }
            
            User user = userOpt.get();
            
            // Update user fields
            user.setFirstName(firstName);
            user.setLastName(lastName);
            user.setEmail(email);
            user.setUserType(userType);
            
            // Update password if requested
            if (Boolean.TRUE.equals(changePassword) && newPassword != null && !newPassword.isEmpty()) {
                user.setHashedPassword(passwordEncoder.encode(newPassword));
            }
            
            // Save the updated user
            userService.saveUser(user);
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "User updated successfully");
            return ResponseEntity.ok(response);
            
        } catch (Exception e) {
            e.printStackTrace();
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", "Error updating user: " + e.getMessage());
            return ResponseEntity.badRequest().body(response);
        }
    }

    @DeleteMapping("/users/delete/{id}")
    @ResponseBody
    public ResponseEntity<?> deleteUser(@PathVariable String id) {
        // Call the service method to delete the user
        try {
            // Convert string ID to UUID
            UUID userId;
            try {
                userId = UUID.fromString(id);
            } catch (IllegalArgumentException e) {
                Map<String, Object> response = new HashMap<>();
                response.put("success", false);
                response.put("message", "Invalid user ID format");
                return ResponseEntity.badRequest().body(response);
            }
            
            userService.deleteUser(userId);
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "User deleted successfully");
            return ResponseEntity.ok(response); // Return 200 OK with success message
        } catch (Exception e) {
            e.printStackTrace();
            Map<String, Object> response = new HashMap<>();
            response.put("success", false);
            response.put("message", "Error deleting user: " + e.getMessage());
            return ResponseEntity.status(500).body(response); // Return 500 with error message
        }
    }
}


