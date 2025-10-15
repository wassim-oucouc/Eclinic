package org.example.eclincprojet.entity;
import jakarta.persistence.Entity;
import jakarta.persistence.Inheritance;
import jakarta.persistence.InheritanceType;

import java.util.Date;

@Entity
public class Patient extends Users {

    private String Cin;
    private Date Naissance;
    private String sex;
    private String adresse;
    private String telephone;

    public Date getNaissance() {
        return Naissance;
    }

    @Override
    public String toString() {
        return "Patient{" +
                "Cin='" + Cin + '\'' +
                ", Naissance=" + Naissance +
                ", sex='" + sex + '\'' +
                ", adresse='" + adresse + '\'' +
                ", telephone='" + telephone + '\'' +
                ", id=" + id +
                ", prenom='" + prenom + '\'' +
                ", nom='" + nom + '\'' +
                ", email='" + email + '\'' +
                ", password='" + password + '\'' +
                ", role=" + role +
                ", actif=" + actif +
                ", created_at=" + created_at +
                ", updated_at=" + updated_at +
                '}';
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
