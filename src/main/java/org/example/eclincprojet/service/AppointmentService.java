package org.example.eclincprojet.service;

import org.example.eclincprojet.dto.request.AppointmentDTO;
import org.example.eclincprojet.dto.response.AppointmentDtoResponse;
import org.example.eclincprojet.entity.Appointment;
import org.example.eclincprojet.entity.Doctor;
import org.example.eclincprojet.entity.Patient;
import org.example.eclincprojet.repository.AppointmentRepository;
import org.example.eclincprojet.repository.impl.AppointmentRepositoryImpl;

public class AppointmentService {

    private final AppointmentRepository appointmentRepository;

    public AppointmentService() {
        this.appointmentRepository = new AppointmentRepositoryImpl();
    }



    public Appointment createAppointment(Appointment appointmentRequest) {
        Appointment appointment = new Appointment();
        appointment.setDate(appointmentRequest.getDate());
        appointment.setHeure(appointmentRequest.getHeure());
        appointment.setDoctor(appointmentRequest.getDoctor());
        appointment.setPatient(appointmentRequest.getPatient());



        return appointment;
    }
}
