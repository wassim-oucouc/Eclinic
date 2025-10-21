package org.example.eclincprojet.repository;

import org.example.eclincprojet.entity.Appointment;
import org.example.eclincprojet.entity.Availibility;

import java.time.LocalTime;

public interface AppointmentRepository {

    Appointment createAppointment(Appointment appointment);

    boolean existsByDoctorAndTime(int doctorId, String jour, LocalTime heure);

    Appointment findById(int id);

    void delete(int id);

    Appointment update(Appointment appointment);

}
