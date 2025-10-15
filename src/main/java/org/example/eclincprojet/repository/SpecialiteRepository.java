package org.example.eclincprojet.repository;

import org.example.eclincprojet.entity.Specialite;

import java.util.List;

public interface SpecialiteRepository {

    public Specialite createSpecialite(Specialite specialite);
    public Specialite updateSpecialite(Specialite specialite);
    public void deleteSpecialite(int id);
    public Specialite findSpecialiteById(int id);
    public List<Specialite> findAllSpecialities();

    }
