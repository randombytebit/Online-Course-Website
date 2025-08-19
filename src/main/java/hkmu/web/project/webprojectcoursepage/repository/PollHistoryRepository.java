// File: src/main/java/hkmu/web/project/webprojectcoursepage/repository/PollHistoryRepository.java

package hkmu.web.project.webprojectcoursepage.repository;

import hkmu.web.project.webprojectcoursepage.model.PollHistory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;
import java.util.UUID;

@Repository
public interface PollHistoryRepository extends JpaRepository<PollHistory, UUID> {

    @Query("SELECT ph FROM PollHistory ph WHERE ph.poll.id = :pollId AND ph.user.id = :userId")
    PollHistory findByPollIdAndUserId(@Param("pollId") UUID pollId, @Param("userId") UUID userId);

    @Query("SELECT ph.poll.id, ph.pollOption, COUNT(ph) " +
            "FROM PollHistory ph " +
            "GROUP BY ph.poll.id, ph.pollOption")
    List<Object[]> countVotesGroupedByPollAndOption();

    Collection<PollHistory> findAllByPoll_Id(UUID pollID);

    int countByPoll_Id(UUID pollID);

    Collection<PollHistory> findAllByUser_Id(UUID userID);
}

