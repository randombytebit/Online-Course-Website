package hkmu.web.project.webprojectcoursepage.service;

import hkmu.web.project.webprojectcoursepage.model.Comment;
import hkmu.web.project.webprojectcoursepage.model.User;
import hkmu.web.project.webprojectcoursepage.repository.CommentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CommentService {
    @Autowired
    private CommentRepository commentRepository;

    public List<Comment> getAllComments() {
        return commentRepository.findByIsDeletedFalse();
    }

    public List<Comment> getCommentsByUser(User user) {
        return commentRepository.findByUser(user);
    }
}
