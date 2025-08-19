// File: src/main/java/hkmu/web/project/webprojectcoursepage/repository/PollRepository.java

package hkmu.web.project.webprojectcoursepage.repository;

import hkmu.web.project.webprojectcoursepage.model.Poll;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Repository
public interface PollRepository extends JpaRepository<Poll, UUID> {
    List<Poll> findByIsVisibleToStudentsTrueAndExpireTimeAfter(LocalDateTime current);

    List<Poll> findAllByIsVisibleToStudentsTrue();
}