package org.example.eclincprojet.dto.response;

import java.sql.Time;

public class AvailibilityDtoResponse {
    private int id;
    private String jour;

    public String getJour() {
        return jour;
    }

    public void setJour(String jour) {
        this.jour = jour;
    }

    private Time heureDebut;
    private Time heureFin;
    private Boolean validité;
    private DoctorDtoResponse doctorDtoResponse;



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
