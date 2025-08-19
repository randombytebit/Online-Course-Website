package hkmu.web.project.webprojectcoursepage.service;

import hkmu.web.project.webprojectcoursepage.model.CourseMaterial;
import hkmu.web.project.webprojectcoursepage.model.Lecture;
import hkmu.web.project.webprojectcoursepage.model.Poll;
import hkmu.web.project.webprojectcoursepage.repository.CourseMaterialRepository;
import hkmu.web.project.webprojectcoursepage.repository.LectureRepository;
import hkmu.web.project.webprojectcoursepage.repository.PollRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import java.util.logging.Logger;

@Service
public class IndexService {
    private final LectureRepository lectureRepository;
    private final CourseMaterialRepository courseMaterialRepository;
    private final PollRepository pollRepository;

    @Autowired
    public IndexService(LectureRepository lectureRepository,
                       CourseMaterialRepository courseMaterialRepository,
                       PollRepository pollRepository) {
        this.lectureRepository = lectureRepository;
        this.courseMaterialRepository = courseMaterialRepository;
        this.pollRepository = pollRepository;
    }

    
    public List<CourseMaterial> getCourseMaterialsByLecture(Lecture lecture) {
        return courseMaterialRepository.findByLecture(lecture);
    }


    public Optional<Lecture> getCurrentLecture() {
        // You can implement logic to determine the current lecture
        // For now, let's return the latest one
        return lectureRepository.findFirstByOrderByYearDescWeekDesc();
    }


    public List<CourseMaterial> listAllCourseMaterial() {
        return courseMaterialRepository.findAll();
    }

    public List<Poll> listAllAvaliablePolls() {
        return pollRepository.findAllByIsVisibleToStudentsTrue();
    }

    public List<Lecture> getAllLecturesByYear(String year) {
        return lectureRepository.findByYear(year);
    }

}
