package hkmu.web.project.webprojectcoursepage.model;

import jakarta.persistence.*;
import java.util.UUID;

@Entity
@Table(name = "material")
public class Material {
    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "materialID")
    private UUID id;

    @Column(name = "materialType", length = 10)
    private String materialType; // "courseMaterial" or "poll"

    // Getters and Setters
    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public String getMaterialType() {
        return materialType;
    }

    public void setMaterialType(String materialType) {
        this.materialType = materialType;
    }
}
