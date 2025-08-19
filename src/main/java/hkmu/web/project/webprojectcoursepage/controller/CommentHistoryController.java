package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.model.Lecture;
import hkmu.web.project.webprojectcoursepage.model.Poll;
import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.repository.CommentRepository;
import hkmu.web.project.webprojectcoursepage.repository.CourseMaterialRepository;
import hkmu.web.project.webprojectcoursepage.repository.LectureRepository;
import hkmu.web.project.webprojectcoursepage.repository.PollRepository;
import hkmu.web.project.webprojectcoursepage.repository.UserRepository;
import hkmu.web.project.webprojectcoursepage.service.CourseMaterialService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

import hkmu.web.project.webprojectcoursepage.model.Comment;

@Controller
@RequestMapping("/comments")
public class CommentHistoryController {


    private CommentRepository commentRepository;
    private UserRepository userRepository;
    private CourseMaterialService courseMaterialService;
    private CourseMaterialRepository courseMaterialRepository;
    private LectureRepository lectureRepository;
    private PollRepository pollRepository;

    @Autowired
    public CommentHistoryController(UserRepository userRepository,
                                    CommentRepository commentRepository,
                                    CourseMaterialService courseMaterialService,
                                    CourseMaterialRepository courseMaterialRepository,
                                    LectureRepository lectureRepository,
                                    PollRepository pollRepository) {
        this.userRepository = userRepository;
        this.commentRepository = commentRepository;
        this.courseMaterialService = courseMaterialService;
        this.courseMaterialRepository = courseMaterialRepository;
        this.lectureRepository = lectureRepository;
        this.pollRepository = pollRepository;
    }

    @GetMapping("/history/all")
    public String showCommentHistoryPage(Model model) {
        List<Comment> lectureComments = commentRepository.findByContextAndIsDeletedFalse("materials");
        List<Comment> pollComments = commentRepository.findByContextAndIsDeletedFalse("poll");
        List<User> users = userRepository.findAll();

        // Create a map to store lecture information for each comment
        Map<UUID, Map<String, String>> commentLectureInfo = new HashMap<>();
        Map<UUID, String> commentPollInfo = new HashMap<>();

        // Debug information
        System.out.println("Total lecture comments: " + lectureComments.size());

        // Process each comment to get its associated lecture information
        for (Comment comment : lectureComments) {
            System.out.println("Processing comment ID: " + comment.getId() + ", Material ID: " + comment.getMaterialId());

            if (comment.getMaterialId() != null) {
                // First get the course material to find its associated lecture ID
                Optional<Lecture> lecture = lectureRepository.findById(comment.getMaterialId());

                Lecture foundLecture = lecture.get();
                Map<String, String> lectureInfo = new HashMap<>();
                lectureInfo.put("year", foundLecture.getYear());
                lectureInfo.put("week", foundLecture.getWeek());
                commentLectureInfo.put(comment.getId(), lectureInfo);
                System.out.println("Added lecture info - Year: " + foundLecture.getYear() + ", Week: " + foundLecture.getWeek());
            }
        }

        for (Comment pollComment : pollComments) {
            if (pollComment.getMaterialId() != null) {
                try {
                    // Get the poll by its ID
                    Optional<Poll> pollOptional = pollRepository.findById(pollComment.getMaterialId());

                    if (pollOptional.isPresent()) {
                        Poll foundPoll = pollOptional.get();
                        commentPollInfo.put(pollComment.getId(), foundPoll.getTitle());
                        System.out.println("Added poll title: " + foundPoll.getTitle());
                    } else {
                        System.out.println("Poll not found for ID: " + pollComment.getMaterialId());
                    }
                } catch (Exception e) {
                    System.out.println("Error retrieving poll info: " + e.getMessage());
                }
            }
        }

        model.addAttribute("lectureComments", lectureComments);
        model.addAttribute("commentLectureInfo", commentLectureInfo);
        model.addAttribute("pollComments", pollComments);
        model.addAttribute("commentPollInfo", commentPollInfo);
        model.addAttribute("userEntries", users);
        model.addAttribute("commentPage", 1);  // Default to page 1 for comments
        model.addAttribute("pollPage", 1);  // Default to page 1 for poll comments

        model.addAttribute("activePage", "commentActivity");

        return "forward:/WEB-INF/jsp/index.jsp";

    }

    @PostMapping("/history/all")
    public String showCommentHistoryByPage(@RequestParam(value = "lecturePage", required = false, defaultValue = "1") int lecturePage,
                                           @RequestParam(value = "page", required = false, defaultValue = "1") int page,
                                           @RequestParam(value = "commentPage", required = false, defaultValue = "1") int commentPage,
                                           @RequestParam(value = "pollPage", required = false, defaultValue = "1") int pollPage,
                                           Model model) {
        // Add pagination parameters to the model
        model.addAttribute("lecturePage", lecturePage);
        model.addAttribute("lectureCurrentPage", lecturePage); // For JSP variable consistency
        model.addAttribute("currentPage", page);  // Map 'page' parameter to 'currentPage' attribute
        model.addAttribute("commentPage", commentPage);  // Add commentPage for comment pagination
        model.addAttribute("pollPage", pollPage);  // Add pollPage for poll comments pagination
        model.addAttribute("pollCurrentPage", pollPage); // For JSP variable consistency
        
        // Call the same logic as the GET method
        List<Comment> lectureComments = commentRepository.findByContextAndIsDeletedFalse("materials");
        List<Comment> pollComments = commentRepository.findByContextAndIsDeletedFalse("poll");
        List<User> users = userRepository.findAll();

        // Create maps to store lecture and poll information for each comment
        Map<UUID, Map<String, String>> commentLectureInfo = new HashMap<>();
        Map<UUID, String> commentPollInfo = new HashMap<>();

        // Process lecture comments
        for (Comment comment : lectureComments) {
            if (comment.getMaterialId() != null) {
                Optional<Lecture> lecture = lectureRepository.findById(comment.getMaterialId());
                if (lecture.isPresent()) {
                    Lecture foundLecture = lecture.get();
                    Map<String, String> lectureInfo = new HashMap<>();
                    lectureInfo.put("year", foundLecture.getYear());
                    lectureInfo.put("week", foundLecture.getWeek());
                    commentLectureInfo.put(comment.getId(), lectureInfo);
                }
            }
        }

        // Process poll comments
        for (Comment pollComment : pollComments) {
            if (pollComment.getMaterialId() != null) {
                try {
                    Optional<Poll> pollOptional = pollRepository.findById(pollComment.getMaterialId());
                    if (pollOptional.isPresent()) {
                        Poll foundPoll = pollOptional.get();
                        commentPollInfo.put(pollComment.getId(), foundPoll.getTitle());
                    }
                } catch (Exception e) {
                    System.out.println("Error retrieving poll info: " + e.getMessage());
                }
            }
        }

        // Add all necessary attributes to the model
        model.addAttribute("lectureComments", lectureComments);
        model.addAttribute("commentLectureInfo", commentLectureInfo);
        model.addAttribute("pollComments", pollComments);
        model.addAttribute("commentPollInfo", commentPollInfo);
        model.addAttribute("userEntries", users);
        model.addAttribute("commentPage", 1);  // Default to page 1 for comments
        model.addAttribute("pollPage", 1);  // Default to page 1 for poll comments

        model.addAttribute("activePage", "commentActivity");

        return "forward:/WEB-INF/jsp/index.jsp";
    }


    @GetMapping("/materials")
    @ResponseBody
    public List<Comment> getMaterialsComments() {
        return commentRepository.findByContextAndIsDeletedFalse("materials");
    }

    @GetMapping("/poll")
    @ResponseBody
    public List<Comment> getPollComments() {
        return commentRepository.findByContextAndIsDeletedFalse("poll");
    }

    @GetMapping("/history")
    public String showSelfCommentHistoryPage(Model model, HttpSession session) {
        // Check if user is authenticated
        Boolean isAuthenticated = (Boolean) session.getAttribute("authenticated");
        if (isAuthenticated == null || !isAuthenticated) {
            return "redirect:/index?showLogin=true";
        }
        
        return showSelfCommentHistory(model, session, null, null);
    }
    
    @PostMapping("/history")
    public String handleSelfCommentHistoryPost(
            @RequestParam(value = "lectureCurrentPage", required = false) Integer lectureCurrentPage,
            @RequestParam(value = "pollCurrentPage", required = false) Integer pollCurrentPage,
            Model model, HttpSession session) {
        return showSelfCommentHistory(model, session, lectureCurrentPage, pollCurrentPage);
    }
    
    private String showSelfCommentHistory(Model model, HttpSession session, 
                                         Integer lectureCurrentPage, Integer pollCurrentPage) {
        String userId = (String) session.getAttribute("userId");

        if (userId == null) {
            // User is not logged in
            model.addAttribute("error", "Please log in to view your poll history");
            return "redirect:/index";  // Redirect to your login page
        } else {
            User user = userRepository.findById(UUID.fromString(userId)).get();
            List<Comment> userComments = commentRepository.findByUser(user);

            // Separate comments by context (materials or poll)
            List<Comment> lectureComments = userComments.stream()
                    .filter(comment -> "materials".equals(comment.getContext()))
                    .toList();

            // Create a map to store lecture information for each comment
            Map<UUID, Map<String, String>> commentLectureInfo = new HashMap<>();

            // Process each lecture comment to get its associated lecture information
            for (Comment comment : lectureComments) {
                System.out.println("Processing comment ID: " + comment.getId() + ", Material ID: " + comment.getMaterialId());

                if (comment.getMaterialId() != null) {
                    try {
                        // Get the lecture by its ID
                        Optional<Lecture> lectureOpt = lectureRepository.findById(comment.getMaterialId());

                        if (lectureOpt.isPresent()) {
                            Lecture foundLecture = lectureOpt.get();
                            Map<String, String> lectureInfo = new HashMap<>();
                            lectureInfo.put("year", foundLecture.getYear());
                            lectureInfo.put("week", foundLecture.getWeek());
                            commentLectureInfo.put(comment.getId(), lectureInfo);
                            System.out.println("Added lecture info - Year: " + foundLecture.getYear() + ", Week: " + foundLecture.getWeek());
                        } else {
                            System.out.println("Lecture not found for ID: " + comment.getMaterialId());
                        }
                    } catch (Exception e) {
                        System.out.println("Error retrieving lecture info: " + e.getMessage());
                    }
                }
            }

            List<Comment> pollComments = userComments.stream()
                    .filter(comment -> "poll".equals(comment.getContext()))
                    .toList();

            // Create a map to store poll titles for each poll comment
            Map<UUID, String> commentPollInfo = new HashMap<>();

            // Process each poll comment to get its associated poll title
            for (Comment comment : pollComments) {
                System.out.println("Processing poll comment ID: " + comment.getId() + ", Material ID: " + comment.getMaterialId());

                if (comment.getMaterialId() != null) {
                    try {
                        // Get the poll by its ID
                        Optional<Poll> pollOpt = pollRepository.findById(comment.getMaterialId());

                        if (pollOpt.isPresent()) {
                            Poll foundPoll = pollOpt.get();
                            commentPollInfo.put(comment.getId(), foundPoll.getTitle());
                            System.out.println("Added poll title: " + foundPoll.getTitle());
                        } else {
                            System.out.println("Poll not found for ID: " + comment.getMaterialId());
                        }
                    } catch (Exception e) {
                        System.out.println("Error retrieving poll info: " + e.getMessage());
                    }
                }
            }

            // Add both types of comments and info to the model
            // Handle lecture comments pagination
            if (lectureCurrentPage == null) {
                // Try to get from session if not provided in request
                lectureCurrentPage = (Integer) session.getAttribute("lectureCurrentPage");
                if (lectureCurrentPage == null) {
                    lectureCurrentPage = 1;
                }
            } else {
                // Store the new page in session
                session.setAttribute("lectureCurrentPage", lectureCurrentPage);
            }
            
            // Handle poll comments pagination
            if (pollCurrentPage == null) {
                // Try to get from session if not provided in request
                pollCurrentPage = (Integer) session.getAttribute("pollCurrentPage");
                if (pollCurrentPage == null) {
                    pollCurrentPage = 1;
                }
            } else {
                // Store the new page in session
                session.setAttribute("pollCurrentPage", pollCurrentPage);
            }
            
            model.addAttribute("userComments", userComments); // All comments
            model.addAttribute("lectureComments", lectureComments); // Only lecture comments
            model.addAttribute("pollComments", pollComments); // Only poll comments
            model.addAttribute("commentLectureInfo", commentLectureInfo); // Lecture info for each comment
            model.addAttribute("commentPollInfo", commentPollInfo); // Poll titles for each poll comment
            model.addAttribute("lectureCurrentPage", lectureCurrentPage);
            model.addAttribute("pollCurrentPage", pollCurrentPage);

            // Debug information
            System.out.println("Total user comments: " + userComments.size());
            System.out.println("Lecture comments: " + lectureComments.size());
            System.out.println("Poll comments: " + pollComments.size());
            System.out.println("Lecture info entries: " + commentLectureInfo.size());
            System.out.println("Poll info entries: " + commentPollInfo.size());
            System.out.println("Lecture current page: " + lectureCurrentPage);
            System.out.println("Poll current page: " + pollCurrentPage);
        }

        model.addAttribute("activePage", "commentHistory");

        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @GetMapping("/history/user/{id}")
    public String showUserCommentHistoryPage(Model model, @PathVariable("id") UUID userId) {
        return showUserCommentHistory(model, userId, null, null);
    }
    
    @PostMapping("/history/user/{id}")
    public String handleUserCommentHistoryPost(
            @PathVariable("id") UUID userId,
            @RequestParam(value = "lectureCurrentPage", required = false) Integer lectureCurrentPage,
            @RequestParam(value = "pollCurrentPage", required = false) Integer pollCurrentPage,
            Model model) {
        return showUserCommentHistory(model, userId, lectureCurrentPage, pollCurrentPage);
    }
    
    private String showUserCommentHistory(Model model, UUID userId, 
                                         Integer lectureCurrentPage, Integer pollCurrentPage) {
        User user = userRepository.findById(userId).get();
        List<Comment> userComments = commentRepository.findByUser(user);

        // Separate comments by context (materials or poll)
        List<Comment> lectureComments = userComments.stream()
                .filter(comment -> "materials".equals(comment.getContext()))
                .toList();

        // Create a map to store lecture information for each comment
        Map<UUID, Map<String, String>> commentLectureInfo = new HashMap<>();

        // Process each lecture comment to get its associated lecture information
        for (Comment comment : lectureComments) {
            System.out.println("Processing comment ID: " + comment.getId() + ", Material ID: " + comment.getMaterialId());

            if (comment.getMaterialId() != null) {
                try {
                    // Get the lecture by its ID
                    Optional<Lecture> lectureOpt = lectureRepository.findById(comment.getMaterialId());

                    if (lectureOpt.isPresent()) {
                        Lecture foundLecture = lectureOpt.get();
                        Map<String, String> lectureInfo = new HashMap<>();
                        lectureInfo.put("year", foundLecture.getYear());
                        lectureInfo.put("week", foundLecture.getWeek());
                        commentLectureInfo.put(comment.getId(), lectureInfo);
                        System.out.println("Added lecture info - Year: " + foundLecture.getYear() + ", Week: " + foundLecture.getWeek());
                    } else {
                        System.out.println("Lecture not found for ID: " + comment.getMaterialId());
                    }
                } catch (Exception e) {
                    System.out.println("Error retrieving lecture info: " + e.getMessage());
                }
            }
        }

        List<Comment> pollComments = userComments.stream()
                .filter(comment -> "poll".equals(comment.getContext()))
                .toList();

        // Create a map to store poll titles for each poll comment
        Map<UUID, String> commentPollInfo = new HashMap<>();

        // Process each poll comment to get its associated poll title
        for (Comment comment : pollComments) {
            System.out.println("Processing poll comment ID: " + comment.getId() + ", Material ID: " + comment.getMaterialId());

            if (comment.getMaterialId() != null) {
                try {
                    // Get the poll by its ID
                    Optional<Poll> pollOpt = pollRepository.findById(comment.getMaterialId());

                    if (pollOpt.isPresent()) {
                        Poll foundPoll = pollOpt.get();
                        commentPollInfo.put(comment.getId(), foundPoll.getTitle());
                        System.out.println("Added poll title: " + foundPoll.getTitle());
                    } else {
                        System.out.println("Poll not found for ID: " + comment.getMaterialId());
                    }
                } catch (Exception e) {
                    System.out.println("Error retrieving poll info: " + e.getMessage());
                }
            }
        }

        // Set default values for pagination if not provided
        if (lectureCurrentPage == null) {
            lectureCurrentPage = 1;
        }
        
        if (pollCurrentPage == null) {
            pollCurrentPage = 1;
        }
        
        model.addAttribute("userComments", userComments);
        model.addAttribute("lectureComments", lectureComments);
        model.addAttribute("pollComments", pollComments);
        model.addAttribute("commentLectureInfo", commentLectureInfo);
        model.addAttribute("commentPollInfo", commentPollInfo);
        model.addAttribute("lectureCurrentPage", lectureCurrentPage);
        model.addAttribute("pollCurrentPage", pollCurrentPage);

        Optional<User> userInfo = userRepository.findById(userId);
        model.addAttribute("userInfo", userInfo);

        model.addAttribute("pageView", "../../WEB-INF/jsp/commentActivityUser.jsp");

        return "forward:/WEB-INF/jsp/index.jsp";
    }
    
    @PostMapping("/delete/{id}")
    public String deleteComment(@PathVariable("id") UUID commentId, 
                               @RequestParam(value = "returnUrl", required = false) String returnUrl) {
        // Find the comment by ID
        Optional<Comment> commentOptional = commentRepository.findById(commentId);
        
        if (commentOptional.isPresent()) {
            Comment comment = commentOptional.get();
            // Soft delete by setting isDeleted flag to true
            comment.setIsDeleted(true);
            commentRepository.save(comment);
            
            System.out.println("Comment deleted (soft delete): " + commentId);
        } else {
            System.out.println("Comment not found for deletion: " + commentId);
        }
        
        // If returnUrl is provided, redirect to that URL, otherwise go back to the comment history page
        if (returnUrl != null && !returnUrl.isEmpty()) {
            return "redirect:" + returnUrl;
        } else {
            return "redirect:/comments/history/all";
        }
    }

}
