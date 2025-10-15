package org.example.eclincprojet.entity;

import jakarta.persistence.*;
import org.example.eclincprojet.enumeration.Role;

import java.time.LocalDate;


@Entity
@Inheritance(strategy = InheritanceType.JOINED)
public class Users {


    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    protected int id;
    protected String prenom;
    protected String nom;
    protected String email;
    protected String password;
    @Column(nullable = false)
    @Enumerated(EnumType.STRING)
    protected Role role;
    protected Boolean actif;
    protected LocalDate created_at;
    protected LocalDate updated_at;

    public LocalDate getCreated_at() {
        return created_at;
    }
    public void setCreated_at(LocalDate created_at) {
        this.created_at = created_at;
    }

    public LocalDate getUpdated_at() {
        return updated_at;
    }

    public void setUpdated_at(LocalDate updated_at) {
        this.updated_at = updated_at;
    }

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public Boolean getActif() {
        return actif;
    }

    public void setActif(Boolean actif) {
        this.actif = actif;
    }


    public void setId(int id) {
        this.id = id;
    }

    public int getId() {
        return id;
    }
}
