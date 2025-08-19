package hkmu.web.project.webprojectcoursepage.repository;

import hkmu.web.project.webprojectcoursepage.model.Lecture;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface LectureRepository extends JpaRepository<Lecture, UUID> {
    Optional<Lecture> findFirstByOrderByYearDescWeekDesc();

    List<Lecture> findByYear(String year);
    
    Optional<Lecture> findByWeekAndYear(String week, String year);

}
