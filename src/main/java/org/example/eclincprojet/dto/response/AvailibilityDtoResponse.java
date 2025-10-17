package org.example.eclincprojet.dto.response;

import java.sql.Time;

public class AvailibilityDtoResponse {
    private int id;
    public enum Jour {
        LUNDI, MARDI, MERCREDI, JEUDI, VENDREDI, SAMEDI, DIMANCHE
    }
    private Jour jour;
    private Time heureDebut;
    private Time heureFin;
    private Boolean validité;
    private DoctorDtoResponse doctorDtoResponse;

    public Jour getJour() {
        return jour;
    }

    public void setJour(Jour jour) {
        this.jour = jour;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public Time getHeureDebut() { return heureDebut; }
    public void setHeureDebut(Time heureDebut) { this.heureDebut = heureDebut; }

    public Time getHeureFin() { return heureFin; }
    public void setHeureFin(Time heureFin) { this.heureFin = heureFin; }

    public Boolean getValidité() { return validité; }
    public void setValidité(Boolean validité) { this.validité = validité; }

    public DoctorDtoResponse getDoctorId() { return doctorDtoResponse; }
    public void setDoctorDtoResponse(DoctorDtoResponse doctorDtoResponse) { this.doctorDtoResponse = doctorDtoResponse; }

}
