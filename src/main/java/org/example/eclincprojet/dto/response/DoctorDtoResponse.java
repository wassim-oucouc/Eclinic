package org.example.eclincprojet.dto.response;

import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import org.example.eclincprojet.entity.Specialite;

public class DoctorDtoResponse extends UserDtoResponse{

    private String matricule;
    private String title;
    private SpécialitéDtoResponse specialite;


    @Override
    public String toString() {
        return "DoctorDtoResponse{" +
                "matricule='" + matricule + '\'' +
                ", title='" + title + '\'' +
                ", specialite=" + specialite +
                ", id=" + id +
                ", prenom='" + prenom + '\'' +
                ", nom='" + nom + '\'' +
                ", email='" + email + '\'' +
                ", created_at=" + created_at +
                ", updated_at=" + updated_at +
                ", role=" + role +
                ", actif=" + actif +
                '}';
    }

    public SpécialitéDtoResponse getSpecialite() {
        return specialite;
    }

    public void setSpecialite(SpécialitéDtoResponse specialite) {
        this.specialite = specialite;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getMatricule() {
        return matricule;
    }

    public void setMatricule(String matricule) {
        this.matricule = matricule;
    }

}
