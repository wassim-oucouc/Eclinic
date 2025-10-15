package org.example.eclincprojet.dto.response;

import java.util.Date;

public class PatientDtoResponse extends UserDtoResponse {

    private String Cin;
    private Date Naissance;
    private String sex;
    private String adresse;

    public String getTelephone() {
        return telephone;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }

    public String getAdresse() {
        return adresse;
    }

    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }

    public String getSex() {
        return sex;
    }

    public void setSex(String sex) {
        this.sex = sex;
    }

    public Date getNaissance() {
        return Naissance;
    }

    public void setNaissance(Date naissance) {
        Naissance = naissance;
    }

    public String getCin() {
        return Cin;
    }

    public void setCin(String cin) {
        Cin = cin;
    }

    private String telephone;
}
