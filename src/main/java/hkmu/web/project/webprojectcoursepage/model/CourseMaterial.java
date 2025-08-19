package hkmu.web.project.webprojectcoursepage.model;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;

import java.sql.Blob;
import java.util.UUID;

@JsonIgnoreProperties({"lecture"}) // Prevents circular reference in JSON
@Entity
@Table(name = "COURSE_MATERIAL")
public class CourseMaterial {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    @Column(name = "COURSE_MATERIALID")
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "LECTUREID")
    private Lecture lecture;

    @Column(name = "MATERIAL_TYPE")
    private String materialType;

    @Column(name = "MATERIAL_NAME", length = 64)
    private String materialName;

    @Column(name = "MATERIAL_SUFFIX", length = 4)
    private Integer materialSuffix;

    @Column(name = "MATERIAL_URL")
    private String materialUrl;

    @Lob
    @Column(name = "RAW_DATA")
    private byte[] rawData;

    // Getters and Setters
    public UUID getId() {
        return id;
    }

    public void setId(UUID id) {
        this.id = id;
    }

    public Lecture getLecture() {
        return lecture;
    }

    public void setLecture(Lecture lecture) {
        this.lecture = lecture;
    }

    public String getMaterialType() {
        return materialType;
    }

    public void setMaterialType(String materialType) {
        this.materialType = materialType;
    }

    public String getMaterialName() {
        return materialName;
    }

    public void setMaterialName(String materialName) {
        this.materialName = materialName;
    }

    public Integer getMaterialSuffix() {
        return materialSuffix;
    }

    public void setMaterialSuffix(Integer materialSuffix) {
        this.materialSuffix = materialSuffix;
    }

    public String getMaterialUrl() {
        return materialUrl;
    }

    public void setMaterialUrl(String materialUrl) {
        this.materialUrl = materialUrl;
    }
    
    public byte[] getRawData() {
        return rawData;
    }
    
    public void setRawData(byte[] rawData) {
        this.rawData = rawData;
    }
}
