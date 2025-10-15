package org.example.eclincprojet.service;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.example.eclincprojet.dto.request.PatientDTO;
import org.example.eclincprojet.dto.response.PatientDtoResponse;
import org.example.eclincprojet.dto.response.UserDtoResponse;
import org.example.eclincprojet.entity.Patient;
import org.example.eclincprojet.entity.Users;
import org.example.eclincprojet.mapper.PatientMapper;
import org.example.eclincprojet.mapper.UserMapper;
import org.example.eclincprojet.repository.AuthRepository;
import org.example.eclincprojet.repository.impl.AuthRepositoryImpl;


@ApplicationScoped
public class AuthService {

    public AuthRepository authRepository;

    public AuthService()
    {
        this.authRepository = new AuthRepositoryImpl();
    }




    public PatientDtoResponse RegisterPatient(PatientDTO patientDTO)
    {
        try
        {
         Patient patient =  PatientMapper.toEntity(patientDTO);
          Patient patientCreated =  this.authRepository.RegisterPatient(patient);
          return PatientMapper.toDtoResponse(patientCreated);
        } catch (RuntimeException e) {
            throw new RuntimeException(e);
        }
    }


    public Boolean checkEmailAndPassword(String email,String password)
    {
        try
        {
            return this.authRepository.checkEmailAndPassword(email,password);
        } catch (RuntimeException e) {
            throw new RuntimeException(e.getMessage());
        }
    }

    public UserDtoResponse getUserByEmail(String email)
    {
        try {
         Users user =    this.authRepository.GetUserByEmail(email);

            return UserMapper.dtoResponse(user);
        }
        catch (RuntimeException e)
        {
            throw new RuntimeException(e.getMessage());
        }
    }
}
