package org.example.eclincprojet.mapper;

import org.example.eclincprojet.dto.request.PatientDTO;
import org.example.eclincprojet.dto.response.PatientDtoResponse;
import org.example.eclincprojet.entity.Patient;

public class PatientMapper {


    public static Patient toEntity(PatientDTO patientDTO)
    {
        if(patientDTO == null)
        {
            return null;
        }
        Patient patient = new Patient();
        patient.setId(patientDTO.getId());
        patient.setPrenom(patientDTO.getPrenom());
        patient.setNom(patientDTO.getNom());
        patient.setEmail(patientDTO.getEmail());
        patient.setPassword(patientDTO.getPassword());
        patient.setTelephone(patientDTO.getTelephone());
        patient.setRole(patientDTO.getRole());
        patient.setAdresse(patientDTO.getAdresse());
        patient.setCin(patientDTO.getCin());
        patient.setSex(patientDTO.getSex());
        patient.setNaissance(patientDTO.getNaissance());
        patient.setActif(patientDTO.getActif());
        patient.setCreated_at(patientDTO.getCreated_at());
        patient.setUpdated_at(patientDTO.getUpdated_at());

        return patient;



    }


    public static PatientDtoResponse toDtoResponse(Patient patient)
    {
        if(patient == null)
        {
            return null;
        }

        PatientDtoResponse patientDtoResponse = new PatientDtoResponse();
        patientDtoResponse.setId(patient.getId());
        patientDtoResponse.setPrenom(patient.getPrenom());
        patientDtoResponse.setNom(patient.getNom());
        patientDtoResponse.setEmail(patient.getEmail());
        patientDtoResponse.setTelephone(patient.getTelephone());
        patientDtoResponse.setRole(patient.getRole());
        patientDtoResponse.setAdresse(patient.getAdresse());
        patientDtoResponse.setCin(patient.getCin());
        patientDtoResponse.setSex(patient.getSex());
        patientDtoResponse.setNaissance(patient.getNaissance());
        patientDtoResponse.setActif(patient.getActif());
        patientDtoResponse.setCreated_at(patient.getCreated_at());
        patientDtoResponse.setUpdated_at(patient.getUpdated_at());

        return patientDtoResponse;
    }
}
