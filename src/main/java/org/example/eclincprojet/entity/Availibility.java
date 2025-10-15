package org.example.eclincprojet.entity;


import jakarta.persistence.*;

import java.sql.Time;

@Entity
public class Availibility {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private int id;
    private enum jour{};
    private Time heureDebutFin;
    private enum status{};
    private Boolean validité;

    public Time getHeureDebutFin() {
        return heureDebutFin;
    }

    public void setHeureDebutFin(Time heureDebutFin) {
        this.heureDebutFin = heureDebutFin;
    }

    public Boolean getValidité() {
        return validité;
    }

    public void setValidité(Boolean validité) {
        this.validité = validité;
    }

    @ManyToOne
    @JoinColumn(name = "doctor_id")
    private Doctor doctor;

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
