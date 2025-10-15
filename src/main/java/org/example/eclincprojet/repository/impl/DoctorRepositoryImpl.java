package org.example.eclincprojet.repository.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Doctor;
import org.example.eclincprojet.repository.DoctorRepository;

import java.util.List;

public class DoctorRepositoryImpl implements DoctorRepository {

    @Override
    public Doctor createDoctor(Doctor doctor) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(doctor);
            tx.commit();
            return doctor;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public Doctor getDoctorById(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Doctor.class, id);
        } finally {
            em.close();
        }
    }

    @Override
    public List<Doctor> getAllDoctors() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Doctor> query = em.createQuery("SELECT d FROM Doctor d", Doctor.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Doctor updateDoctor(Doctor doctor) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Doctor updated = em.merge(doctor);
            tx.commit();
            return updated;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public void deleteDoctor(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Doctor doctor = em.find(Doctor.class, id);
            if (doctor != null) {
                em.remove(doctor);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }
}
