package org.example.eclincprojet.repository.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Availibility;
import org.example.eclincprojet.repository.AvailibilityRepository;

import java.util.ArrayList;
import java.util.List;

public class AvailibilityRepositoryImpl implements AvailibilityRepository {

    @Override
    public Availibility createAvailibility(Availibility availibility) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            em.persist(availibility);
            tx.commit();
            return availibility;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public Availibility updateAvailibility(Availibility availibility) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Availibility updated = em.merge(availibility);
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
    public void deleteAvailibility(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Availibility availibility = em.find(Availibility.class, id);
            if (availibility != null) {
                em.remove(availibility);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    public Availibility findAvailibilityById(int id)
    {
        EntityManager em = JPAUtil.getEntityManager();
        try
        {
            Availibility availibility = em.find(Availibility.class,id);
            return availibility;
        } finally {
            em.close();
        }
    }
    @Override
    public List<Availibility> getAvailableDaysByDoctorId(int doctorId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Availibility> query = em.createQuery(
                    "SELECT a FROM Availibility a WHERE a.doctor.id = :doctorId",
                    Availibility.class
            );
            query.setParameter("doctorId", doctorId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
    @Override
    public List<Availibility> getAllAvailibilities() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Availibility> query =
                    em.createQuery("SELECT a FROM Availibility a", Availibility.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Availibility> getAvailabilityByDoctorAndDay(int doctorId,String jour)
    {
        EntityManager em = JPAUtil.getEntityManager();
        try
        {
            TypedQuery<Availibility> query = em.createQuery(
                    "SELECT a FROM Availibility a WHERE a.doctor.id = :doctorId AND a.jour = :jour",
                    Availibility.class
            );
            query.setParameter("doctorId",doctorId);

            query.setParameter("jour",jour);

            return query.getResultList();
        }
        finally {
            em.close();
        }
    }
}
