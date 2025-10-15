package org.example.eclincprojet.mapper;

import org.example.eclincprojet.dto.request.SpécialitéDTO;
import org.example.eclincprojet.dto.response.SpécialitéDtoResponse;
import org.example.eclincprojet.entity.Specialite;

public class SpécialitéMapper {


    public static Specialite toEntity(SpécialitéDTO spécialitéDTO)
    {
        Specialite specialite = new Specialite();
        specialite.setId(spécialitéDTO.getId());
        specialite.setNom(spécialitéDTO.getNom());
        specialite.setDescription(spécialitéDTO.getDescription());
        specialite.setDepartment(DepartmentMapper.toEntity(spécialitéDTO.getDepartment()));

        return specialite;
    }

    public static SpécialitéDtoResponse dtoResponse(Specialite specialite)
    {
        SpécialitéDtoResponse spécialitéDtoResponse = new SpécialitéDtoResponse();
        spécialitéDtoResponse.setId(specialite.getId());
        spécialitéDtoResponse.setNom(specialite.getNom());
        spécialitéDtoResponse.setDescription(specialite.getDescription());
        spécialitéDtoResponse.setDepartmentDtoResponse(DepartmentMapper.toDTOResponse(specialite.getDepartment()));
        return spécialitéDtoResponse;
    }
}
