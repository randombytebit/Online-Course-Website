// File: src/main/java/hkmu/web/project/webprojectcoursepage/model/Poll.java

package hkmu.web.project.webprojectcoursepage.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.time.Duration;
import java.util.UUID;

@Entity
@Table(name = "polls")
public class Poll {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "pollid")
    private UUID id;

    @Column(name = "POLL_TITLE", length = 128)
    private String title;

    @Column(name = "POLL_CONTENT", length = 256)
    private String content;

    @Column(name = "POLL_CREATION_TIME")
    private LocalDateTime creationTime;

    @Column(name = "POLL_EXPIRE_TIME")
    private LocalDateTime expireTime;

    @Column(name = "POLL_OPTION1", length = 64)
    private String option1;

    @Column(name = "POLL_OPTION2", length = 64)
    private String option2;

    @Column(name = "POLL_OPTION3", length = 64)
    private String option3;

    @Column(name = "POLL_OPTION4", length = 64)
    private String option4;

    @Column(name = "IS_VISIBLE_TO_STUDENTS")
    private Boolean isVisibleToStudents;

    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public LocalDateTime getCreationTime() {
        return creationTime;
    }

    public void setCreationTime(LocalDateTime creationTime) {
        this.creationTime = creationTime;
    }

    public LocalDateTime getExpireTime() {
        return expireTime;
    }

    public void setExpireTime(LocalDateTime expireTime) {
        this.expireTime = expireTime;
    }

    public String getOption1() {
        return option1;
    }

    public void setOption1(String option1) {
        this.option1 = option1;
    }

    public String getOption2() {
        return option2;
    }

    public void setOption2(String option2) {
        this.option2 = option2;
    }

    public String getOption3() {
        return option3;
    }

    public void setOption3(String option3) {
        this.option3 = option3;
    }

    public String getOption4() {
        return option4;
    }

    public void setOption4(String option4) {
        this.option4 = option4;
    }

    public Boolean getIsVisibleToStudents() {
        return isVisibleToStudents;
    }

    public void setIsVisibleToStudents(Boolean visibleToStudents) {
        isVisibleToStudents = visibleToStudents;
    }

    // Helper methods for JSP
    public boolean isOpen() {
        return LocalDateTime.now().isBefore(expireTime);
    }

    public long getRemainingDays() {
        return Duration.between(LocalDateTime.now(), expireTime).toDays();
    }

    public long getRemainingHours() {
        return Duration.between(LocalDateTime.now(), expireTime).toHours() % 24;
    }
}

