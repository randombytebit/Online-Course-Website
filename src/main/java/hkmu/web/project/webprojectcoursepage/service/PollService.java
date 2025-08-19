// File: src/main/java/hkmu/web/project/webprojectcoursepage/service/PollService.java

package hkmu.web.project.webprojectcoursepage.service;

import hkmu.web.project.webprojectcoursepage.model.Poll;
import hkmu.web.project.webprojectcoursepage.repository.PollRepository;
import hkmu.web.project.webprojectcoursepage.repository.PollHistoryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class PollService {

    @Autowired
    private PollRepository pollRepository;

    @Autowired
    private PollHistoryRepository pollHistoryRepository;

    public List<Poll> getVisibleActivePolls() {
        return pollRepository.findByIsVisibleToStudentsTrueAndExpireTimeAfter(LocalDateTime.now());
    }

    public List<Poll> getAllPolls() {
        return pollRepository.findAll();
    }

    public Map<UUID, Map<String, Long>> getPollOptionCounts() {
        List<Object[]> results = pollHistoryRepository.countVotesGroupedByPollAndOption();

        Map<UUID, Map<String, Long>> voteCounts = new HashMap<>();

        for (Object[] row : results) {
            UUID pollId = (UUID) row[0];
            String option = (String) row[1];
            Long count = (Long) row[2];

            voteCounts.computeIfAbsent(pollId, k -> new HashMap<>()).put(option, count);
        }

        return voteCounts;
    }
}
