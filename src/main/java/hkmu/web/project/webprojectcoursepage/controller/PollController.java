// File: src/main/java/hkmu/web/project/webprojectcoursepage/controller/PollController.java

package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.dto.PollResultDTO;
import hkmu.web.project.webprojectcoursepage.model.Comment;
import hkmu.web.project.webprojectcoursepage.model.Poll;
import hkmu.web.project.webprojectcoursepage.model.PollHistory;
import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.repository.CommentRepository;
import hkmu.web.project.webprojectcoursepage.repository.PollHistoryRepository;
import hkmu.web.project.webprojectcoursepage.repository.PollRepository;
import hkmu.web.project.webprojectcoursepage.repository.UserRepository;
import hkmu.web.project.webprojectcoursepage.service.PollService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/poll")
public class PollController {

    @Autowired
    private PollService pollService;

    @Autowired
    private CommentRepository commentRepository;

    @Autowired
    private PollHistoryRepository pollHistoryRepository;

    @Autowired
    private PollRepository pollRepository;

    @Autowired
    private UserRepository userRepository;

    @GetMapping("")
    public String getAllPollPage(Model model, HttpSession session) {
        // Check if user is authenticated
        Boolean isAuthenticated = (Boolean) session.getAttribute("authenticated");
        if (isAuthenticated == null || !isAuthenticated) {
            return "redirect:/index?showLogin=true";
        }
        
        model.addAttribute("polls", pollService.getVisibleActivePolls());
        model.addAttribute("activePage", "poll");

        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @GetMapping("/{id}")
    public String getPollPage(@PathVariable("id") String pollId, Model model, HttpSession session) {
        // Check if user is authenticated
        Boolean isAuthenticated = (Boolean) session.getAttribute("authenticated");
        if (isAuthenticated == null || !isAuthenticated) {
            return "redirect:/index?showLogin=true";
        }
        
        return showPollPage(pollId, null, model, session);
    }
    
    @PostMapping("/{id}")
    public String handlePollPagePost(@PathVariable("id") String pollId, 
                                    @RequestParam(value = "commentPage", required = false) Integer commentPage,
                                    Model model, HttpSession session) {
        return showPollPage(pollId, commentPage, model, session);
    }
    
    private String showPollPage(String pollId, Integer commentPage, Model model, HttpSession session) {

        Poll pollInfo;
        UUID pollID;

        try {
            pollID = UUID.fromString(pollId);
            pollInfo = pollRepository.findById(pollID)
                    .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Poll not found"));
        } catch (IllegalArgumentException error) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Poll not found");
        }

        model.addAttribute("pollInfo", pollInfo);

        // Fetch history entries
        Collection<PollHistory> history = pollHistoryRepository.findAllByPoll_Id(pollID);

        // Create option letter to name mapping
        Map<String, String> optionNames = new HashMap<>();
        if (pollInfo != null) {
            optionNames.put("A", pollInfo.getOption1());
            optionNames.put("B", pollInfo.getOption2());
            optionNames.put("C", pollInfo.getOption3());
            optionNames.put("D", pollInfo.getOption4());
        }
        model.addAttribute("optionNames", optionNames);
        model.addAttribute("pollHistEntry", history);

        // Calculate total votes
        int totalVotes = pollHistoryRepository.countByPoll_Id(pollID);
        model.addAttribute("totalVotes", totalVotes);

        // Calculate statistics for each option
        Map<String, Long> optionCounts = history.stream()
                .collect(Collectors.groupingBy(PollHistory::getPollOption, Collectors.counting()));

        List<PollResultDTO> pollResults = new ArrayList<>();
        for (Map.Entry<String, Long> entry : optionCounts.entrySet()) {
            String option = entry.getKey();
            long count = entry.getValue();
            double percentage = totalVotes > 0 ? (count * 100.0) / totalVotes : 0.0;
            pollResults.add(new PollResultDTO(option, count, percentage));
        }

        // Convert list to map for easier access in JSP
        Map<String, PollResultDTO> resultMap = new HashMap<>();
        resultMap.put("A", new PollResultDTO("A", 0, 0));
        resultMap.put("B", new PollResultDTO("B", 0, 0));
        resultMap.put("C", new PollResultDTO("C", 0, 0));
        resultMap.put("D", new PollResultDTO("D", 0, 0));

        // Override with actual results
        for (PollResultDTO result : pollResults) {
            resultMap.put(result.getOption(), result);
        }

        model.addAttribute("pollResults", resultMap);
        model.addAttribute("historyCurrentPage", 1);

        // Check if the current user has already voted on this poll
        String userId = (String) session.getAttribute("userId");
        if (userId != null) {
            try {
                UUID userUUID = UUID.fromString(userId);
                User currentUser = userRepository.findById(userUUID).orElse(null);
                
                if (currentUser != null) {
                    PollHistory userVote = pollHistoryRepository.findByPollIdAndUserId(pollID, currentUser.getId());
                    if (userVote != null) {
                        // Convert option letter back to number for the form
                        String selectedOption = null;
                        switch (userVote.getPollOption()) {
                            case "A":
                                selectedOption = "1";
                                break;
                            case "B":
                                selectedOption = "2";
                                break;
                            case "C":
                                selectedOption = "3";
                                break;
                            case "D":
                                selectedOption = "4";
                                break;
                        }
                        model.addAttribute("userVote", userVote);
                        model.addAttribute("selectedOption", selectedOption);
                    }
                }
            } catch (IllegalArgumentException e) {
                // Invalid UUID format in session, just continue without user vote info
                model.addAttribute("error", "Invalid user session format");
            }
        }

        List<Comment> comments = commentRepository.findByContextAndMaterialId("poll", UUID.fromString(pollId));
        model.addAttribute("comments", comments);
        
        // Handle comment pagination
        Integer commentCurrentPage = commentPage;
        if (commentCurrentPage == null) {
            // Try to get from session if not provided in request
            commentCurrentPage = (Integer) session.getAttribute("pollCommentCurrentPage");
            if (commentCurrentPage == null) {
                commentCurrentPage = 1;
            }
        } else {
            // Store the new page in session
            session.setAttribute("pollCommentCurrentPage", commentCurrentPage);
        }
        
        model.addAttribute("commentCurrentPage", commentCurrentPage);

        model.addAttribute("pageView", "../../WEB-INF/jsp/pollView.jsp");

        return "forward:/WEB-INF/jsp/index.jsp";
    }



    @PostMapping("/vote")
    public String vote(@RequestParam("pollId") String pollIdStr,
                       @RequestParam("selectedOption") String selectedOption,
                       HttpSession session, Model model) {

        UUID pollId;
        try {
            pollId = UUID.fromString(pollIdStr);
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", "Invalid Poll ID format.");
            return "redirect:/poll";
        }

        if (!selectedOption.matches("[1-4]")) {
            model.addAttribute("error", "Invalid option.");
            return "redirect:/poll/" + pollIdStr;
        }

        Poll poll = pollRepository.findById(pollId).orElse(null);
        if (poll == null) {
            model.addAttribute("error", "Poll not found.");
            return "redirect:/poll";
        }
        
        // Check if poll is still open
        if (!poll.isOpen()) {
            model.addAttribute("error", "This poll has expired and is no longer accepting votes.");
            return "redirect:/poll/" + pollIdStr;
        }

        // Get userId from session
        String userId = (String) session.getAttribute("userId");
        if (userId == null) {
            model.addAttribute("error", "You must be logged in to vote.");
            return "redirect:/poll/" + pollIdStr;
        }
        
        // Convert userId to UUID
        UUID userUUID;
        try {
            userUUID = UUID.fromString(userId);
        } catch (IllegalArgumentException e) {
            model.addAttribute("error", "Invalid user session. Please log in again.");
            return "redirect:/poll/" + pollIdStr;
        }
        
        // Get user from repository
        User user = userRepository.findById(userUUID).orElse(null);
        if (user == null) {
            model.addAttribute("error", "User not found. Please log in again.");
            return "redirect:/poll/" + pollIdStr;
        }
        
        String optionLetter;
        switch (selectedOption) {
            case "1":
                optionLetter = "A";
                break;
            case "2":
                optionLetter = "B";
                break;
            case "3":
                optionLetter = "C";
                break;
            case "4":
                optionLetter = "D";
                break;
            default:
                optionLetter = "A";
        }

        // Check if user has already voted on this poll
        PollHistory existingVote = pollHistoryRepository.findByPollIdAndUserId(pollId, user.getId());
        
        if (existingVote != null) {
            // Update existing vote
            existingVote.setPollOption(optionLetter);
            existingVote.setPollTime(LocalDateTime.now());
            pollHistoryRepository.save(existingVote);
        } else {
            // Create new vote
            PollHistory history = new PollHistory();
            history.setId(UUID.randomUUID());
            history.setPoll(poll);
            history.setPollOption(optionLetter);
            history.setPollTime(LocalDateTime.now());
            history.setUser(user);
            pollHistoryRepository.save(history);
        }

        return "redirect:/poll/" + pollIdStr;
    }
    @PostMapping("/comment")
    public String postComment(@RequestParam("pollId") String pollId, @RequestParam("content") String content, HttpSession session) {
        String userId = (String) session.getAttribute("userId");

        try {
            // Debug output to help diagnose issues
            System.out.println("Received comment request - pollId: " + pollId + ", userId: " + userId);
            
            // Validate pollId format
            if (pollId == null || pollId.trim().isEmpty()) {
                System.out.println("Poll ID is empty or null");
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Poll ID cannot be empty");
            }
            
            // Validate userId from session
            if (userId == null || userId.trim().isEmpty()) {
                System.out.println("User ID not found in session");
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "User ID not found in session");
            }
            
            // Try to parse UUIDs with specific error handling
            UUID pollUUID;
            try {
                pollUUID = UUID.fromString(pollId.trim());
                System.out.println("Successfully parsed poll UUID: " + pollUUID);
            } catch (IllegalArgumentException e) {
                System.out.println("Invalid poll ID format: " + pollId);
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid poll ID format");
            }
            
            // Find user by ID
            User user;
            try {
                user = userRepository.findById(UUID.fromString(userId.trim()))
                        .orElseThrow(() -> new RuntimeException("User not found"));
                System.out.println("Found user: " + user.getUsername());
            } catch (IllegalArgumentException e) {
                System.out.println("Invalid user ID format: " + userId);
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid user ID format");
            }

            // Save comment if content is not empty
            if (content != null && !content.trim().isEmpty()) {
                Comment comment = new Comment();
                comment.setContent(content.trim());
                comment.setUser(user);
                comment.setContext("poll");
                comment.setIsDeleted(false);
                comment.setCommentDate(); // Set the comment date
                comment.setMaterialUUID(pollUUID); // Set the poll UUID as the material UUID
                commentRepository.save(comment);
                System.out.println("Comment saved successfully");
                
                // After posting a comment, go to the last page to see the new comment
                List<Comment> comments = commentRepository.findByContextAndMaterialId("poll", pollUUID);
                int totalPages = (int) Math.ceil((double) comments.size() / 8);
                session.setAttribute("pollCommentCurrentPage", totalPages > 0 ? totalPages : 1);
            }

            return "redirect:/poll/" + pollId;

        } catch (ResponseStatusException e) {
            // Re-throw ResponseStatusException as is
            System.out.println("ResponseStatusException: " + e.getMessage());
            throw e;
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("Unexpected error: " + e.getMessage());
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Error saving comment: " + e.getMessage());
        }
    }


}



