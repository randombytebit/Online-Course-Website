package hkmu.web.project.webprojectcoursepage.controller;

import hkmu.web.project.webprojectcoursepage.model.Comment;
import hkmu.web.project.webprojectcoursepage.service.CommentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class CommentController {
    private final CommentService commentService;

    public CommentController(CommentService commentService) {
        this.commentService = commentService;
    }

    @GetMapping("/comment")
    public String getComments(Model model) {
        List<Comment> comments = commentService.getAllComments();
        model.addAttribute("comments", comments);
        model.addAttribute("activePage", "comment");
        return "forward:/WEB-INF/jsp/index.jsp";
    }
}
