package hkmu.web.project.webprojectcoursepage.model;

import jakarta.persistence.*;
import java.util.UUID;

@Entity
@Table(name = "lecture")
public class Lecture {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "lectureID")
    private UUID id;

    @Column(name = "lectureWeek", length = 2)
    private String week;

    @Column(name = "lectureYear", length = 4)
    private String year;

    // Getters and Setters
    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public String getWeek() {
        return week;
    }

    public void setWeek(String week) {
        this.week = week;
    }

    public String getYear() {
        return year;
    }

    public void setYear(String year) {
        this.year = year;
    }
}
