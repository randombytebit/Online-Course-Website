// File: src/main/java/hkmu/web/project/webprojectcoursepage/model/PollHistory.java

package hkmu.web.project.webprojectcoursepage.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "pollHistory")
public class PollHistory {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @ManyToOne
    @JoinColumn(name = "pollid", referencedColumnName = "pollid", nullable = false)
    private Poll poll;

    @ManyToOne
    @JoinColumn(name = "userid")
    private User user;

    @Column(name = "pollTime")
    private LocalDateTime pollTime;

    @Column(name = "pollOption", length = 1)
    private String pollOption;

    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public Poll getPoll() {
        return poll;
    }

    public void setPoll(Poll poll) {
        this.poll = poll;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public LocalDateTime getPollTime() {
        return pollTime;
    }

    public void setPollTime(LocalDateTime pollTime) {
        this.pollTime = pollTime;
    }

    public String getPollOption() {
        return pollOption;
    }

    public void setPollOption(String pollOption) {
        this.pollOption = pollOption;
    }
}
