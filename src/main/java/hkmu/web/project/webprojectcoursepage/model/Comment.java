package hkmu.web.project.webprojectcoursepage.model;

import jakarta.persistence.*;

import java.time.LocalDateTime;
import java.util.UUID;

@Entity
@Table(name = "comment")
public class Comment {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "commentID")
    private UUID id;

    @ManyToOne
    @JoinColumn(name = "userId")
    private User user;

    @Column(name = "commentContent")
    private String content;

    @Column(name = "isDeleted")
    private Boolean isDeleted;

    @Column(name = "context")
    private String context;

    @Column(name = "commentDate")
    private LocalDateTime commentDate;

    @Column(name = "materialID")
    private UUID materialId;

    public String getContext() {
        return context;
    }

    public void setContext(String context) {
        this.context = context;
    }

    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public Boolean getIsDeleted() {
        return isDeleted;
    }

    public void setIsDeleted(Boolean isDeleted) {
        this.isDeleted = isDeleted;
    }
    
    // Helper methods to access user information directly from comment
    public String getUsername() {
        return user != null ? user.getUsername() : "Unknown";
    }
    
    public String getUserFullName() {
        return user != null ? user.getPersonName() : "Unknown User";
    }
    
    public UUID getUserId() {
        return user != null ? user.getId() : null;
    }
    
    public String getUserType() {
        return user != null ? user.getUserType() : "Unknown";
    }
    
    public String getFormattedDate() {
        if (commentDate == null) {
            return "";
        }
        return commentDate.format(java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
    }

    public LocalDateTime setCommentDate(LocalDateTime commentDate) {
        this.commentDate = commentDate;
        return commentDate;
    }

    public void setCommentDate() {
        this.commentDate = LocalDateTime.now();
    }

    public LocalDateTime getCommentDate() {
        return commentDate;
    }

    public void setMaterialUUID(UUID materialId) {
        this.materialId = materialId;
    }
    
    public UUID getMaterialId() {
        return materialId;
    }
    
    public void setMaterialId(UUID materialId) {
        this.materialId = materialId;
    }

}
