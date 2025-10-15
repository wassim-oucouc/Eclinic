package org.example.eclincprojet.dto.request;

import org.example.eclincprojet.entity.Users;

import java.util.Date;

public class PatientDTO extends UserDTO {

    private String Cin;
    private Date Naissance;
    private String sex;
    private String adresse;
    private String telephone;

    public String getCin() {
        return Cin;
    }

    public void setCin(String cin) {
        Cin = cin;
    }

    public Date getNaissance() {
        return Naissance;
    }

    public void setNaissance(Date naissance) {
        Naissance = naissance;
    }

    @Override
    public String toString() {
        return "PatientDTO{" +
                "Cin='" + Cin + '\'' +
                ", Naissance=" + Naissance +
                ", sex='" + sex + '\'' +
                ", adresse='" + adresse + '\'' +
                ", telephone='" + telephone + '\'' +
                ", id=" + id +
                ", prenom='" + prenom + '\'' +
                ", nom='" + nom + '\'' +
                ", password='" + password + '\'' +
                ", email='" + email + '\'' +
                ", role=" + role +
                ", actif=" + actif +
                ", created_at=" + created_at +
                ", updated_at=" + updated_at +
                '}';
    }

    public String getSex() {
        return sex;
    }

    public void setSex(String sex) {
        this.sex = sex;
    }

    public String getAdresse() {
        return adresse;
    }

    public void setAdresse(String adresse) {
        this.adresse = adresse;
    }

    public String getTelephone() {
        return telephone;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }
}
