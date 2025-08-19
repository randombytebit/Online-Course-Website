package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.model.*;
import hkmu.web.project.webprojectcoursepage.repository.LectureRepository;
import hkmu.web.project.webprojectcoursepage.service.CommentService;
import hkmu.web.project.webprojectcoursepage.service.IndexService;
import hkmu.web.project.webprojectcoursepage.service.UserService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import jakarta.servlet.http.HttpSession;

import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Controller
public class IndexController {
    private final IndexService indexService;
    private final LectureRepository lectureRepository;
    private final UserService userService;
    private final CommentService commentService;

    private static final Logger logger = LoggerFactory.getLogger(IndexController.class);

    @Autowired
    public IndexController(IndexService indexService, LectureRepository lectureRepository, UserService userService, CommentService commentService) {
        this.indexService = indexService;
        this.lectureRepository = lectureRepository;
        this.userService = userService;
        this.commentService = commentService;
    }

    @GetMapping({"/", "/index"})
    public String index(Model model, HttpSession session) {
        // Add lectures to the model
        String currentCourseYear = String.valueOf(java.time.LocalDateTime.now().getYear());
        List<Lecture> lectures = indexService.getAllLecturesByYear(currentCourseYear);
        model.addAttribute("lectures", lectures);

        Optional<Lecture> currentLecture;
        
        // Check if there's a selected lecture in session
        UUID selectedLectureId = (UUID) session.getAttribute("selectedLectureId");
        if (selectedLectureId != null) {
            currentLecture = lectureRepository.findById(selectedLectureId);
            logger.info("Using lecture from session: {}", selectedLectureId);
        } else {
            currentLecture = indexService.getCurrentLecture();
            logger.info("Using default current lecture");
        }

        // Add current lecture to model
        currentLecture.ifPresent(lecture -> model.addAttribute("currentLecture", lecture));

        // Get materials for the current lecture only
        List<CourseMaterial> courseMaterials;
        if (currentLecture.isPresent()) {
            courseMaterials = indexService.getCourseMaterialsByLecture(currentLecture.get());
        } else {
            courseMaterials = Collections.emptyList();
        }
        model.addAttribute("courseMaterials", courseMaterials);

        List<Poll> polls = indexService.listAllAvaliablePolls();
        model.addAttribute("polls", polls);

        List<User> users = userService.findAllUsers();
        model.addAttribute("users", users);

        List<Comment> comments = commentService.getAllComments();
        model.addAttribute("comments", comments);

        model.addAttribute("activePage", "overView");

        return "forward:/WEB-INF/jsp/index.jsp";
    }

    @PostMapping("/select-lecture")
    public String selectLecture(@RequestParam UUID lectureId, HttpSession session) {
        logger.info("IndexController: select-lecture called with lectureId: {}", lectureId);
        session.setAttribute("selectedLectureId", lectureId);
        return "redirect:/index";
    }
    
    // Add a handler for the path used in courseMaterial.jsp
    @PostMapping("/course-materials/select-lecture")
    public String selectLectureFromCourseMaterials(@RequestParam UUID lectureId, 
                                                  @RequestParam(value = "commentPage", required = false) Integer commentPage,
                                                  HttpSession session) {
        logger.info("IndexController: course-materials/select-lecture called with lectureId: {}", lectureId);
        session.setAttribute("selectedLectureId", lectureId);
        
        // Store comment page in session if provided
        if (commentPage != null) {
            session.setAttribute("commentCurrentPage", commentPage);
            logger.info("Storing commentPage: {}", commentPage);
        }
        
        return "redirect:/course-materials";
    }
    
    @PostMapping("/course-materials/add-lecture")
    public String addLecture(@RequestParam String week, HttpSession session) {
        // Check if user is a teacher
        String userType = (String) session.getAttribute("userType");
        if (userType == null || !userType.equalsIgnoreCase("teacher")) {
            return "redirect:/course-materials?error=unauthorized";
        }
        
        try {
            // Create a new lecture for the current year
            Lecture lecture = new Lecture();
            lecture.setWeek(week);
            lecture.setYear(String.valueOf(java.time.LocalDateTime.now().getYear()));
            
            // Save the lecture
            Lecture savedLecture = lectureRepository.save(lecture);
            
            // Set the newly created lecture as the selected lecture
            session.setAttribute("selectedLectureId", savedLecture.getId());
            
            logger.info("Added new lecture: Week {} for year {}", week, lecture.getYear());
            return "redirect:/course-materials?success=lectureAdded";
            
        } catch (Exception e) {
            logger.error("Error adding lecture: {}", e.getMessage());
            return "redirect:/course-materials?error=addFailed";
        }
    }
    
    @PostMapping("/course-materials/delete-lecture/{id}")
    public String deleteLecture(@PathVariable UUID id, HttpSession session) {
        // Check if user is a teacher
        String userType = (String) session.getAttribute("userType");
        if (userType == null || !userType.equalsIgnoreCase("teacher")) {
            return "redirect:/course-materials?error=unauthorized";
        }
        
        try {
            // Check if lecture exists
            Optional<Lecture> lectureOpt = lectureRepository.findById(id);
            if (lectureOpt.isEmpty()) {
                return "redirect:/course-materials?error=lectureNotFound";
            }
            
            // Delete the lecture
            lectureRepository.deleteById(id);
            
            // Clear the selected lecture if it was the one deleted
            UUID selectedLectureId = (UUID) session.getAttribute("selectedLectureId");
            if (selectedLectureId != null && selectedLectureId.equals(id)) {
                session.removeAttribute("selectedLectureId");
            }
            
            logger.info("Deleted lecture with ID: {}", id);
            return "redirect:/course-materials?success=lectureDeleted";
            
        } catch (Exception e) {
            logger.error("Error deleting lecture: {}", e.getMessage());
            return "redirect:/course-materials?error=deleteFailed";
        }
    }
}
