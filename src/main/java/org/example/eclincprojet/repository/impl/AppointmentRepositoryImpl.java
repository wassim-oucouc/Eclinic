package org.example.eclincprojet.repository.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Appointment;
import org.example.eclincprojet.repository.AppointmentRepository;

import java.time.LocalTime;

public class AppointmentRepositoryImpl implements AppointmentRepository {

    @Override
    public Appointment createAppointment(Appointment appointment) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = null;
        try {
            tx = em.getTransaction();
            tx.begin();

            em.persist(appointment);

            tx.commit();
            return appointment;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw new RuntimeException("Erreur lors de la création du rendez-vous : " + e.getMessage());
        } finally {
            em.close();
        }
    }

    @Override
    public boolean existsByDoctorAndTime(int doctorId, String jour, LocalTime heure) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Long> query = em.createQuery(
                    "SELECT COUNT(a) FROM Appointment a " +
                            "WHERE a.doctor.id = :doctorId AND UPPER(a.jour) = UPPER(:jour) AND a.heure = :heure",
                    Long.class
            );
            query.setParameter("doctorId", doctorId);
            query.setParameter("jour", jour);
            query.setParameter("heure", java.sql.Time.valueOf(heure));

            Long count = query.getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }

    @Override
    public Appointment findById(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Appointment.class, id);
        } finally {
            em.close();
        }
    }

    @Override
    public Appointment update(Appointment appointment) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = null;
        try {
            tx = em.getTransaction();
            tx.begin();

            Appointment updated = em.merge(appointment);

            tx.commit();
            return updated;
        } catch (Exception e) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw new RuntimeException("Erreur lors de la mise à jour du rendez-vous : " + e.getMessage());
        } finally {
            em.close();
        }
    }

    @Override
    public void delete(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = null;
        try {
            tx = em.getTransaction();
            tx.begin();

            Appointment appointment = em.find(Appointment.class, id);
            if (appointment != null) {
                em.remove(appointment);
            }

            tx.commit();
        } catch (Exception e) {
            if (tx != null && tx.isActive()) tx.rollback();
            throw new RuntimeException("Erreur lors de la suppression du rendez-vous : " + e.getMessage());
        } finally {
            em.close();
        }
    }
}
