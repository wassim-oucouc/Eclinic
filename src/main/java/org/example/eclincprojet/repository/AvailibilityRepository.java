package org.example.eclincprojet.repository;

import org.example.eclincprojet.entity.Availibility;

import java.util.ArrayList;
import java.util.List;

public interface AvailibilityRepository {


    public Availibility createAvailibility(Availibility availibility);

    public Availibility updateAvailibility(Availibility availibility);

    public void deleteAvailibility(int id);

    public List<Availibility> getAllAvailibilities();

    public Availibility findAvailibilityById(int id);

    public List<Availibility> getAvailableDaysByDoctorId(int id);

    public List<Availibility> getAvailabilityByDoctorAndDay(int doctorId,String jour);


}
