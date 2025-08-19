package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.model.Student;
import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.repository.StudentRepository;
import hkmu.web.project.webprojectcoursepage.repository.UserRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.server.ResponseStatusException;

import java.util.Optional;
import java.util.UUID;

@Controller
public class ProfileController {

    private UserRepository userRepository;
    private StudentRepository studentRepository;

    @Autowired
    public ProfileController(UserRepository userRepository, StudentRepository studentRepository) {
        this.userRepository = userRepository;
        this.studentRepository = studentRepository;
    }

    @GetMapping("/profile")
    public String profilePage(HttpSession httpSession, Model model) {
        String userId = (String) httpSession.getAttribute("userId");

        if (userId == null) {
            // User is not logged in
            model.addAttribute("error", "Please log in to view your profile");
            return "redirect:/index";  // Redirect to your login page
        }

        try {
            UUID userID = UUID.fromString(userId);
            Optional<User> userOptional = userRepository.findById(userID);
            if (userOptional.isPresent()) {
                User user = userOptional.get();
                model.addAttribute("user", user);

                // If user is a student, fetch and add student information
                if ("student".equals(user.getUserType())) {
                    Optional<Student> studentOptional = studentRepository.findById(userID);
                    studentOptional.ifPresent(student -> model.addAttribute("student", student));
                }
            } else {
                throw new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found");
            }
        } catch (IllegalArgumentException e) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid user ID format");
        }
        model.addAttribute("pageView", "../../WEB-INF/jsp/profile.jsp");

        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@ModelAttribute User updatedUser,
                                String phoneNumber,
                                HttpSession httpSession,
                                RedirectAttributes redirectAttributes) {
        String userId = (String) httpSession.getAttribute("userId");

        if (userId == null) {
            redirectAttributes.addFlashAttribute("error", "Please log in to update your profile");
            return "redirect:/index";
        }

        if (!isPhoneNumberValid(phoneNumber)) {
            redirectAttributes.addFlashAttribute("error", "Unable to update your profile: Invalid Phone Number");
        } else if (!isEmailValid(updatedUser.getEmail())) {
            redirectAttributes.addFlashAttribute("error", "Unable to update your profile: Invalid Email");
        } else {

            try {
                UUID userID = UUID.fromString(userId);
                Optional<User> existingUserOpt = userRepository.findById(userID);

                if (existingUserOpt.isPresent()) {
                    User existingUser = existingUserOpt.get();

                    // Update basic user information
                    existingUser.setFirstName(updatedUser.getFirstName());
                    existingUser.setLastName(updatedUser.getLastName());
                    existingUser.setEmail(updatedUser.getEmail());

                    // Save user information
                    User savedUser = userRepository.save(existingUser);

                    // Handle student-specific updates
                    if ("student".equals(existingUser.getUserType())) {
                        Optional<Student> studentOptional = studentRepository.findById(userID);
                        if (studentOptional.isPresent()) {
                            Student student = studentOptional.get();
                            // Update student's phone number if provided
                            if (phoneNumber != null && !phoneNumber.trim().isEmpty()) {
                                student.setPhoneNumber(phoneNumber.trim());
                                studentRepository.save(student);
                            }
                        } else {
                            // Log warning or handle case where student record doesn't exist
                            redirectAttributes.addFlashAttribute("warning",
                                    "Basic profile updated, but student information could not be updated.");
                            return "redirect:/profile";
                        }
                    }

                    // Update session attributes
                    httpSession.setAttribute("firstName", savedUser.getFirstName());
                    httpSession.setAttribute("lastName", savedUser.getLastName());

                    redirectAttributes.addFlashAttribute("success", "Profile updated successfully!");
                } else {
                    redirectAttributes.addFlashAttribute("error", "User not found");
                }
            } catch (IllegalArgumentException e) {
                redirectAttributes.addFlashAttribute("error", "Invalid user ID format");
            } catch (Exception e) {
                redirectAttributes.addFlashAttribute("error", "An error occurred while updating the profile");
            }
        }

        return "redirect:/profile";
    }

    private boolean isPhoneNumberValid(String phoneNumber) {
        return phoneNumber.matches("^[245689]\\d{7}$");
    }

    private boolean isEmailValid(String email) {
        return email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");
    }


}