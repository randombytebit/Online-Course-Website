package hkmu.web.project.webprojectcoursepage.model;

import jakarta.persistence.*;
import java.util.UUID;

@Entity
@Table(name = "users")
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "userID")
    private UUID id;

    @Column(name = "userName", length = 25)
    private String username;

    @Column(name = "userType", length = 25)
    private String userType;

    @Column(name = "userFirstName", length = 30)
    private String firstName;

    @Column(name = "userLastName", length = 30)
    private String lastName;

    @Column(name = "hashPassword", length = 60)
    private String hashedPassword;

    @Column(name = "userEmail")
    private String email;

    @OneToOne(mappedBy = "user", cascade = CascadeType.ALL)
    private Student student;

    // Getters and Setters
    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public String getPersonName(){
        return firstName + " " + lastName;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getUserType() {
        return userType;
    }

    public void setUserType(String userType) {
        this.userType = userType;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getHashedPassword() {
        return hashedPassword;
    }

    public void setHashedPassword(String hashedPassword) {
        this.hashedPassword = hashedPassword;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }


    public String getUserName() {
        return username != null ? username : firstName + " " + lastName;
    }

    public Student getStudent() {
        return student;
    }

    public void setStudent(Student student) {
        this.student = student;
    }
}
