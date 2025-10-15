package org.example.eclincprojet.dto.request;

import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import org.example.eclincprojet.entity.Specialite;
import org.example.eclincprojet.entity.Users;

public class DoctorDTO extends UserDTO {

    private String matricule;
    private String title;
    @ManyToOne
    @JoinColumn(name = "specialite_id")
    private SpécialitéDTO specialiteDTO;

    public String getMatricule() {
        return matricule;
    }

    public void setMatricule(String matricule) {
        this.matricule = matricule;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public SpécialitéDTO getSpecialite() {
        return specialiteDTO;
    }

    public void setSpecialite(SpécialitéDTO specialiteDTO) {
        this.specialiteDTO = specialiteDTO;
    }
}
