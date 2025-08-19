package hkmu.web.project.webprojectcoursepage.service;

import hkmu.web.project.webprojectcoursepage.model.CourseMaterial;
import hkmu.web.project.webprojectcoursepage.model.Lecture;
import hkmu.web.project.webprojectcoursepage.repository.CourseMaterialRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class CourseMaterialService {

    private final CourseMaterialRepository courseMaterialRepository;

    @Autowired
    public CourseMaterialService(CourseMaterialRepository courseMaterialRepository) {
        this.courseMaterialRepository = courseMaterialRepository;
    }

    public List<CourseMaterial> findAllCourseMaterials() {
        return courseMaterialRepository.findAll();
    }

    public Optional<CourseMaterial> findCourseMaterialById(UUID id) {
        return courseMaterialRepository.findById(id);
    }

    public List<CourseMaterial> findCourseMaterialsByLectureId(UUID lectureId) {
        return courseMaterialRepository.findByLectureId(lectureId);
    }

    public List<CourseMaterial> findCourseMaterialsByLecture(Lecture lecture) {
        return courseMaterialRepository.findByLecture(lecture);
    }

    public List<CourseMaterial> findCourseMaterialsByType(String materialType) {
        return courseMaterialRepository.findByMaterialType(materialType);
    }

    public CourseMaterial saveCourseMaterial(CourseMaterial courseMaterial) {
        return courseMaterialRepository.save(courseMaterial);
    }

    public void deleteCourseMaterial(UUID id) {
        courseMaterialRepository.deleteById(id);
    }
}
