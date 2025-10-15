package org.example.eclincprojet.entity;


import jakarta.persistence.*;

@Entity
public class Doctor extends Users {


    private String matricule;
    private String title;
     @ManyToOne
     @JoinColumn(name = "specialite_id")
    private Specialite specialite;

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

    public Specialite getSpécialité() {
        return specialite;
    }

    public void setSpécialité(Specialite spécialité) {
        this.specialite = spécialité;
    }

    public Specialite getSpecialite() {
        return specialite;
    }

    public void setSpecialite(Specialite specialite) {
        this.specialite = specialite;
    }

}
