package org.example.eclincprojet.entity;


import jakarta.persistence.*;

import java.sql.Time;

@Entity
public class Availibility {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private int id;
    private String jour;
    private Time heureDebut;
    private Time heureFin;

    public String getJour() {
        return jour;
    }

    public void setJour(String jour) {
        this.jour = jour;
    }

    private enum status{ACTIF,INACTIF};
    private Boolean validité;
    @ManyToOne
    @JoinColumn(name = "doctor_id")
    private Doctor doctor;



    public Boolean getValidité() {
        return validité;
    }

    public Time getHeureDebut() {
        return heureDebut;
    }

    public void setHeureDebut(Time heureDebut) {
        this.heureDebut = heureDebut;
    }

    public Time getHeureFin() {
        return heureFin;
    }

    public void setHeureFin(Time heureFin) {
        this.heureFin = heureFin;
    }

    public void setValidité(Boolean validité) {
        this.validité = validité;
    }

    public Doctor getDoctor() {
        return doctor;
    }

    public void setDoctor(Doctor doctor) {
        this.doctor = doctor;
    }


    public void setId(int id) {
        this.id = id;
    }

    public int getId() {
        return id;
    }
}
