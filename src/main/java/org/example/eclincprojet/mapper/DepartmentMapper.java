package org.example.eclincprojet.mapper;

import org.example.eclincprojet.dto.request.DepartmentDTO;
import org.example.eclincprojet.dto.request.PatientDTO;
import org.example.eclincprojet.dto.response.DepartmentDtoResponse;
import org.example.eclincprojet.entity.Department;
import org.example.eclincprojet.entity.Patient;

public class DepartmentMapper{


    public static Department toEntity(DepartmentDTO departmentDTO)
    {
        if(departmentDTO == null)
        {
            return null;
        }

        Department department = new Department();
        department.setId(departmentDTO.getId());
        department.setDescription(departmentDTO.getDescription());
        department.setNom(departmentDTO.getNom());
        return department;

    }

    public static DepartmentDtoResponse toDTOResponse(Department department)
    {

        DepartmentDtoResponse dto = new DepartmentDtoResponse();
        dto.setId(department.getId());
        dto.setNom(department.getNom());
        dto.setDescription(department.getDescription());

        return dto;
    }
}
