package hkmu.web.project.webprojectcoursepage.repository;

import hkmu.web.project.webprojectcoursepage.model.Material;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.UUID;
import java.util.List;

@Repository
public interface MaterialRepository extends JpaRepository<Material, UUID> {
    List<Material> findByMaterialType(String materialType);
}
