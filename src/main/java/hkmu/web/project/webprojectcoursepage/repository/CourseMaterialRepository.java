package hkmu.web.project.webprojectcoursepage.repository;

import hkmu.web.project.webprojectcoursepage.model.CourseMaterial;
import hkmu.web.project.webprojectcoursepage.model.Lecture;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;
import java.util.List;

@Repository
public interface CourseMaterialRepository extends JpaRepository<CourseMaterial, UUID> {
    List<CourseMaterial> findByMaterialSuffixBetween(int start, int end);
    Optional<CourseMaterial> findByMaterialName(String materialName);
    List<CourseMaterial> findByLecture(Lecture lecture);
    List<CourseMaterial> findByMaterialType(String materialType);
    List<CourseMaterial> findByLectureId(UUID lectureId);
}
