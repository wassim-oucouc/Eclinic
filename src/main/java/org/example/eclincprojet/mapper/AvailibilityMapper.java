package org.example.eclincprojet.mapper;

import org.example.eclincprojet.dto.request.AvailibilityDTO;
import org.example.eclincprojet.dto.response.AvailibilityDtoResponse;
import org.example.eclincprojet.entity.Availibility;
import org.example.eclincprojet.entity.Doctor;

public class AvailibilityMapper {

    public static Availibility toEntity(AvailibilityDTO dto) {
        if (dto == null) {
            return null;
        }

        Availibility availibility = new Availibility();
        availibility.setId(dto.getId());
        availibility.setHeureDebut(dto.getHeureDebut());
        availibility.setHeureFin(dto.getHeureFin());
        availibility.setJour(dto.getJour());
        availibility.setValidité(dto.getValidité());
        availibility.setDoctor(DoctorMapper.toEntity(dto.getDoctorDTO()));

        return availibility;
    }

    public static AvailibilityDtoResponse toDTOResponse(Availibility availibility) {
        if (availibility == null) {
            return null;
        }
        AvailibilityDtoResponse dto = new AvailibilityDtoResponse();
        dto.setId(availibility.getId());
        dto.setHeureDebut(availibility.getHeureDebut());
        dto.setHeureFin(availibility.getHeureFin());
        dto.setJour(availibility.getJour());
        dto.setValidité(availibility.getValidité());
        dto.setDoctorDtoResponse(DoctorMapper.toDTOResponse(availibility.getDoctor()));

        return dto;
    }
}
