package org.example.eclincprojet.service;

import org.example.eclincprojet.dto.request.DoctorDTO;
import org.example.eclincprojet.dto.response.DoctorDtoResponse;
import org.example.eclincprojet.entity.Doctor;
import org.example.eclincprojet.mapper.DoctorMapper;
import org.example.eclincprojet.repository.DoctorRepository;
import org.example.eclincprojet.repository.impl.DoctorRepositoryImpl;

import java.util.List;
import java.util.stream.Collectors;

public class DoctorService {

    private final DoctorRepository doctorRepository;

    public DoctorService() {
        this.doctorRepository = new DoctorRepositoryImpl();
    }

    public DoctorDtoResponse createDoctor(DoctorDTO doctorDTO) {
        Doctor doctor = DoctorMapper.toEntity(doctorDTO);
        Doctor savedDoctor = doctorRepository.createDoctor(doctor);
        return DoctorMapper.toDTOResponse(savedDoctor);
    }

    public DoctorDtoResponse getDoctorById(int id) {
        Doctor doctor = doctorRepository.getDoctorById(id);
        return DoctorMapper.toDTOResponse(doctor);
    }

    public Doctor getDoctorEntityById(int id)
    {
        return doctorRepository.getDoctorById(id);
    }

    public List<DoctorDtoResponse> getAllDoctors() {
        return doctorRepository.getAllDoctors()
                .stream()
                .map(DoctorMapper::toDTOResponse)
                .collect(Collectors.toList());
    }

    public DoctorDtoResponse updateDoctor(DoctorDTO doctorDTO) {
        Doctor doctor = DoctorMapper.toEntity(doctorDTO);
        Doctor updated = doctorRepository.updateDoctor(doctor);
        return DoctorMapper.toDTOResponse(updated);
    }

    public void deleteDoctor(int id) {
        doctorRepository.deleteDoctor(id);
    }
}
