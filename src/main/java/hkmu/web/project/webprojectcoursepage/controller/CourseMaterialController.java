package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.model.*;
import hkmu.web.project.webprojectcoursepage.repository.CommentRepository;
import hkmu.web.project.webprojectcoursepage.repository.CourseMaterialRepository;
import hkmu.web.project.webprojectcoursepage.repository.LectureRepository;
import hkmu.web.project.webprojectcoursepage.repository.UserRepository;
import hkmu.web.project.webprojectcoursepage.service.IndexService;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.*;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.server.ResponseStatusException;

import java.io.IOException;
import java.util.*;

@Controller
@RequestMapping({"/course-materials", "/materials"})
public class CourseMaterialController {

    @Autowired
    private CommentRepository commentRepository;
    private final CourseMaterialRepository courseMaterialRepository;
    private final LectureRepository lectureRepository;
    private final UserRepository userRepository;
    private final IndexService indexService;

    @Autowired
    public CourseMaterialController(CourseMaterialRepository courseMaterialRepository, LectureRepository lectureRepository, UserRepository userRepository, IndexService indexService) {
        this.courseMaterialRepository = courseMaterialRepository;
        this.lectureRepository = lectureRepository;
        this.userRepository = userRepository;
        this.indexService = indexService;
    }

    //todo: use blob for materials
    @GetMapping
    public String showCourseMaterialsPage(Model model, HttpSession session) {
        // Check if user is authenticated
        Boolean isAuthenticated = (Boolean) session.getAttribute("authenticated");
        if (isAuthenticated == null || !isAuthenticated) {
            return "redirect:/index?showLogin=true";
        }
        
        String currentCourseYear = String.valueOf(java.time.LocalDateTime.now().getYear());
        List<Lecture> lectures = indexService.getAllLecturesByYear(currentCourseYear);
        model.addAttribute("lectures", lectures);

        Optional<Lecture> currentLecture;

        try {
            // Check if there's a selected lecture in session
            UUID selectedLectureId = (UUID) session.getAttribute("selectedLectureId");
            if (selectedLectureId != null) {
                currentLecture = lectureRepository.findById(selectedLectureId);
            } else {
                currentLecture = indexService.getCurrentLecture();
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

            List<Comment> comments = commentRepository.findByContextAndMaterialId("materials", currentLecture.get().getId());
            
            // Get comment page from session or default to 1
            Integer commentCurrentPage = (Integer) session.getAttribute("commentCurrentPage");
            if (commentCurrentPage == null) {
                commentCurrentPage = 1;
            }
            
            model.addAttribute("commentCurrentPage", commentCurrentPage);
            model.addAttribute("comments", comments);

            List<Poll> polls = indexService.listAllAvaliablePolls();
            model.addAttribute("polls", polls);


            model.addAttribute("activePage", "courseMaterial");

            return "forward:/WEB-INF/jsp/index.jsp";

        } catch (Exception e) {
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Error loading course materials page");
        }
    }

    // Lecture
    @GetMapping("/api/filter/lecture")
    @ResponseBody
    public ResponseEntity<List<CourseMaterial>> getLectureMaterials() {
        List<CourseMaterial> materials = courseMaterialRepository.findByMaterialSuffixBetween(3001, 3010);
        return new ResponseEntity<>(materials, HttpStatus.OK);
    }

    // Tutorial
    @GetMapping("/api/filter/tutorial")
    @ResponseBody
    public ResponseEntity<List<CourseMaterial>> getTutorialMaterials() {
        List<CourseMaterial> materials = courseMaterialRepository.findByMaterialSuffixBetween(3011, 3020);
        return new ResponseEntity<>(materials, HttpStatus.OK);
    }

    // Reference
    @GetMapping("/api/filter/reference")
    @ResponseBody
    public ResponseEntity<List<CourseMaterial>> getReferenceMaterials() {
        List<CourseMaterial> materials = courseMaterialRepository.findByMaterialSuffixBetween(3021, 3030);
        return new ResponseEntity<>(materials, HttpStatus.OK);
    }

    // Recording
    @GetMapping("/api/filter/recording")
    @ResponseBody
    public ResponseEntity<List<CourseMaterial>> getRecordingMaterials() {
        List<CourseMaterial> materials = courseMaterialRepository.findByMaterialSuffixBetween(3031, 3050);
        return new ResponseEntity<>(materials, HttpStatus.OK);
    }




    @GetMapping("/files/{filename:.+}")
    @ResponseBody
    public ResponseEntity<byte[]> serveFile(@PathVariable String filename, HttpSession session) {
        // Check if user is authenticated
        Boolean isAuthenticated = (Boolean) session.getAttribute("authenticated");
        if (isAuthenticated == null || !isAuthenticated) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(null);
        }
        
        try {
            String materialName = filename.substring(0, filename.lastIndexOf('.'));
            String materialType = filename.substring(filename.lastIndexOf('.'));

            Optional<CourseMaterial> materialOptional = courseMaterialRepository.findByMaterialName(materialName);
            if (materialOptional.isEmpty()) {
                System.out.println("Material not found in database: " + materialName);
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(null);
            }

            CourseMaterial material = materialOptional.get();
            byte[] fileData = material.getRawData();
            
            if (fileData == null || fileData.length == 0) {
                System.out.println("File data not found in database for: " + materialName);
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(null);
            }

            String fullFilename = material.getMaterialName() + material.getMaterialType();
            String contentType;
            
            // Determine content type based on file extension
            if (material.getMaterialType().equalsIgnoreCase(".pdf")) {
                contentType = MediaType.APPLICATION_PDF_VALUE;
            } else if (material.getMaterialType().equalsIgnoreCase(".mp4")) {
                contentType = "video/mp4";
            } else if (material.getMaterialType().equalsIgnoreCase(".jpg") || 
                       material.getMaterialType().equalsIgnoreCase(".jpeg")) {
                contentType = MediaType.IMAGE_JPEG_VALUE;
            } else if (material.getMaterialType().equalsIgnoreCase(".png")) {
                contentType = MediaType.IMAGE_PNG_VALUE;
            } else {
                contentType = MediaType.APPLICATION_OCTET_STREAM_VALUE;
            }
            
            return ResponseEntity.ok()
                    .contentType(MediaType.parseMediaType(contentType))
                    .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"" + fullFilename + "\"")
                    .body(fileData);

        } catch (Exception e) {
            System.out.println("Error serving file: " + filename + " | Error: " + e.getMessage());
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(null);
        }
    }

    @PostMapping("/comment")
    public String postComment(@RequestParam("lectureId") String lectureId,
                              @RequestParam("content") String content,
                              HttpSession session) {
        String userId = (String) session.getAttribute("userId");

        try {
            // Validate lectureId format
            if (lectureId == null || lectureId.trim().isEmpty()) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Lecture ID cannot be empty");
            }
            
            // Validate userId from session
            if (userId == null || userId.trim().isEmpty()) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "User ID not found in session");
            }
            
            // Try to parse UUIDs with specific error handling for each
            UUID lectureUUID;
            try {
                lectureUUID = UUID.fromString(lectureId.trim());
            } catch (IllegalArgumentException e) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid lecture ID format");
            }
            
            // Find user by ID
            User user;
            try {
                user = userRepository.findById(UUID.fromString(userId.trim()))
                        .orElseThrow(() -> new RuntimeException("User not found"));
            } catch (IllegalArgumentException e) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid user ID format");
            }

            // Save comment if content is not empty
            if (content != null && !content.trim().isEmpty()) {
                Comment comment = new Comment();
                comment.setContent(content.trim());
                comment.setUser(user);
                comment.setIsDeleted(false);
                comment.setContext("materials");
                comment.setCommentDate();
                comment.setMaterialUUID(lectureUUID);
                commentRepository.save(comment);
            }

            // Store selected lecture in session
            session.setAttribute("selectedLectureId", lectureUUID); // Store the UUID object directly
            
            // After posting a comment, go to the last page to see the new comment
            List<Comment> comments = commentRepository.findByContextAndMaterialId("materials", lectureUUID);
            int totalPages = (int) Math.ceil((double) comments.size() / 8);
            session.setAttribute("commentCurrentPage", totalPages > 0 ? totalPages : 1);
            
            return "redirect:/course-materials";  // Trigger a GET and re-render the page

        } catch (ResponseStatusException e) {
            // Re-throw ResponseStatusException as is
            throw e;
        } catch (Exception e) {
            e.printStackTrace();
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Error saving comment: " + e.getMessage());
        }
    }


    @PostMapping("/material/{id}")
    public String getMaterial(@PathVariable UUID id, Model model, HttpSession session, HttpServletResponse response) {
        Optional<CourseMaterial> materialOptional = courseMaterialRepository.findById(id);

        if (materialOptional.isEmpty()) {
            return "redirect:/course-materials";
        }

        CourseMaterial material = materialOptional.get();

        // If the material is a URL type, redirect to the external URL
        if ("url".equals(material.getMaterialType())) {
            return "redirect:" + material.getMaterialUrl();
        }

        // For file resources, redirect to the file serving endpoint
        return "redirect:/course-materials/files/" + material.getMaterialName() + material.getMaterialType();
    }


    @GetMapping("/comments/list")
    @ResponseBody
    public List<Comment> listComments() {
        return commentRepository.findByIsDeletedFalse();
    }
    
    @PostMapping("/delete/{id}")
    public String deleteMaterial(@PathVariable UUID id, HttpSession session) {
        try {
            Optional<CourseMaterial> materialOpt = courseMaterialRepository.findById(id);
            
            if (materialOpt.isEmpty()) {
                throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Material not found");
            }
            
            CourseMaterial material = materialOpt.get();
            
            // Store the lecture ID before deleting the material
            UUID lectureId = material.getLecture().getId();
            
            // Delete the material
            courseMaterialRepository.delete(material);
            
            // Keep the same lecture selected
            session.setAttribute("selectedLectureId", lectureId);
            
            return "redirect:/course-materials";
            
        } catch (Exception e) {
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Error deleting material: " + e.getMessage());
        }
    }
    
    @PostMapping("/upload")
    public String uploadFile(@RequestParam("file") MultipartFile file, 
                             @RequestParam("week") String week,
                             HttpSession session) {
        try {
            if (file.isEmpty()) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Please select a file to upload");
            }
            
            // Extract week number from the format "Week X"
            String weekNumber;
            if (week.startsWith("Week ")) {
                weekNumber = week.substring(5).trim();
            } else {
                weekNumber = week;
            }
            
            // Find the lecture for the selected week
            String currentYear = String.valueOf(java.time.LocalDateTime.now().getYear());
            Optional<Lecture> lectureOpt = lectureRepository.findByWeekAndYear(weekNumber, currentYear);
            
            Lecture lecture;
            if (lectureOpt.isPresent()) {
                lecture = lectureOpt.get();
            } else {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Lecture week not found: " + weekNumber + " for year " + currentYear);
            }
            
            // Process the file
            String originalFilename = file.getOriginalFilename();
            String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
            String baseName = originalFilename.substring(0, originalFilename.lastIndexOf("."));
            
            // Create a new course material
            CourseMaterial material = new CourseMaterial();
            material.setLecture(lecture);
            material.setMaterialName(baseName);
            material.setMaterialType(fileExtension);
            
            // Set material suffix based on file type
            if (fileExtension.equalsIgnoreCase(".pdf")) {
                material.setMaterialSuffix(3001); // Lecture material
            } else if (fileExtension.equalsIgnoreCase(".mp4")) {
                material.setMaterialSuffix(3031); // Recording
            } else {
                material.setMaterialSuffix(3021); // Reference material
            }
            
            // Store the file content in the database as a byte array
            try {
                material.setRawData(file.getBytes());
            } catch (IOException e) {
                throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Failed to read file data: " + e.getMessage());
            }
            
            // Save the material to the database
            courseMaterialRepository.save(material);
            
            // Store selected lecture in session
            session.setAttribute("selectedLectureId", lecture.getId());
            
            return "redirect:/course-materials";
            
        } catch (ResponseStatusException e) {
            throw e;
        } catch (Exception e) {
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Error uploading file: " + e.getMessage());
        }
    }
}
