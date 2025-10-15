package org.example.eclincprojet.dto.request;

import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import org.example.eclincprojet.entity.Department;

public class SpécialitéDTO {

    private int id;
    private String nom;
    private String description;
    private DepartmentDTO departmentDTO;

    public int getId() {
        return id;
    }

    @Override
    public String toString() {
        return "SpécialitéDTO{" +
                "id=" + id +
                ", nom='" + nom + '\'' +
                ", description='" + description + '\'' +
                ", departmentDTO=" + departmentDTO +
                '}';
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public DepartmentDTO getDepartment() {
        return departmentDTO;
    }

    public void setDepartment(DepartmentDTO department) {
        this.departmentDTO = department;
    }
}
