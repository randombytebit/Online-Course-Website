package hkmu.web.project.webprojectcoursepage.repository;

import hkmu.web.project.webprojectcoursepage.model.Comment;
import hkmu.web.project.webprojectcoursepage.model.Lecture;
import hkmu.web.project.webprojectcoursepage.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;
import java.util.List;

@Repository
public interface CommentRepository extends JpaRepository<Comment, UUID> {
    List<Comment> findByUser(User user);
    List<Comment> findByIsDeletedFalse();
    List<Comment> findByContextAndIsDeletedFalse(String context);

    List<Comment> findByContextAndMaterialId(String context, UUID materialId);
}
