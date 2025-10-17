package org.example.eclincprojet.repository;

import org.example.eclincprojet.entity.Availibility;

import java.util.List;

public interface AvailibilityRepository {


    public Availibility createAvailibility(Availibility availibility);

    public Availibility updateAvailibility(Availibility availibility);

    public void deleteAvailibility(int id);

    public List<Availibility> getAllAvailibilities();


}
