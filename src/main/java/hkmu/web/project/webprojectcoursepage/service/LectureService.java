package hkmu.web.project.webprojectcoursepage.service;

import hkmu.web.project.webprojectcoursepage.model.Lecture;
import hkmu.web.project.webprojectcoursepage.repository.LectureRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
public class LectureService {
    private final LectureRepository lectureRepository;

    @Autowired
    public LectureService(LectureRepository lectureRepository) {
        this.lectureRepository = lectureRepository;
    }

    public List<Lecture> findAll() {
        return lectureRepository.findAll();
    }

    public Optional<Lecture> findById(UUID id) {
        return lectureRepository.findById(id);
    }
}
