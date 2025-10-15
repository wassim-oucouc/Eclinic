package org.example.eclincprojet.mapper;

import org.example.eclincprojet.dto.request.DoctorDTO;
import org.example.eclincprojet.dto.response.DoctorDtoResponse;
import org.example.eclincprojet.entity.Doctor;
import org.example.eclincprojet.entity.Specialite;

public class DoctorMapper {

    public static Doctor toEntity(DoctorDTO doctorDTO) {
        if (doctorDTO == null) {
            return null;
        }

        Doctor doctor = new Doctor();
        doctor.setId(doctorDTO.getId());
        doctor.setNom(doctorDTO.getNom());
        doctor.setPrenom(doctorDTO.getPrenom());
        doctor.setEmail(doctorDTO.getEmail());
        doctor.setPassword(doctorDTO.getPassword());
        doctor.setActif(doctorDTO.getActif());
        doctor.setMatricule(doctorDTO.getMatricule());
        doctor.setTitle(doctorDTO.getTitle());
        doctor.setSpecialite(SpécialitéMapper.toEntity(doctorDTO.getSpecialite()));
        doctor.setRole(doctorDTO.getRole());
        doctor.setCreated_at(doctorDTO.getCreated_at());
        doctor.setUpdated_at(doctorDTO.getUpdated_at());



        return doctor;
    }

    // Convertit une entité Doctor en réponse DTO (pour renvoyer au client)
    public static DoctorDtoResponse toDTOResponse(Doctor doctor) {
        if (doctor == null) {
            return null;
        }

        DoctorDtoResponse dto = new DoctorDtoResponse();
        dto.setId(doctor.getId());
        dto.setNom(doctor.getNom());
        dto.setPrenom(doctor.getPrenom());
        dto.setEmail(doctor.getEmail());
        dto.setActif(doctor.getActif());
        dto.setMatricule(doctor.getMatricule());
        dto.setTitle(doctor.getTitle());
        dto.setRole(doctor.getRole());
        dto.setCreated_at(doctor.getCreated_at());
        dto.setUpdated_at(doctor.getUpdated_at());



        return dto;
    }
}
