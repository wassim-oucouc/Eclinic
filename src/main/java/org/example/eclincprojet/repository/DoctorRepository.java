package org.example.eclincprojet.repository;

import org.example.eclincprojet.entity.Doctor;

import java.util.List;

public interface DoctorRepository {

    public Doctor createDoctor(Doctor doctor);
    public Doctor updateDoctor(Doctor doctor);
    public void deleteDoctor(int id);
    public Doctor getDoctorById(int id);
    public List<Doctor> getAllDoctors();
    }
