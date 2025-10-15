package org.example.eclincprojet.dto.response;

import org.example.eclincprojet.dto.request.DepartmentDTO;

public class SpécialitéDtoResponse {

    private int id;
    private String nom;
    private String description;

    @Override
    public String toString() {
        return "SpécialitéDtoResponse{" +
                "id=" + id +
                ", nom='" + nom + '\'' +
                ", description='" + description + '\'' +
                ", departmentDtoResponse=" + departmentDtoResponse +
                '}';
    }

    private DepartmentDtoResponse departmentDtoResponse;

    public int getId() {
        return id;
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

    public DepartmentDtoResponse getDepartmentDtoResponse() {
        return departmentDtoResponse;
    }

    public void setDepartmentDtoResponse(DepartmentDtoResponse departmentDtoResponse) {
        this.departmentDtoResponse = departmentDtoResponse;
    }

}
