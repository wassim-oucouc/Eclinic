package org.example.eclincprojet.dto.request;

import javax.print.Doc;
import java.sql.Time;

public class AvailibilityDTO {
    private int id;
    public enum Jour {
        LUNDI, MARDI, MERCREDI, JEUDI, VENDREDI, SAMEDI, DIMANCHE
    }

    public Jour getJour() {
        return jour;
    }

    public void setJour(Jour jour) {
        this.jour = jour;
    }

    private Jour jour;
    private Time heureDebut;
    private Time heureFin;
    private Boolean validité;
    private DoctorDTO doctorDTO;


    public int getId() { return id; }
    public void setId(int id) { this.id = id; }


    public Time getHeureDebut() { return heureDebut; }
    public void setHeureDebut(Time heureDebut) { this.heureDebut = heureDebut; }

    public Time getHeureFin() { return heureFin; }
    public void setHeureFin(Time heureFin) { this.heureFin = heureFin; }

    public Boolean getValidité() { return validité; }
    public void setValidité(Boolean validité) { this.validité = validité; }

    public DoctorDTO getDoctorDTO() { return doctorDTO; }
    public void setDoctorDTO(DoctorDTO doctorDTO) { this.doctorDTO = doctorDTO; }
}
