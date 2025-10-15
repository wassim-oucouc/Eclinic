package org.example.eclincprojet.repository.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Department;
import org.example.eclincprojet.entity.Specialite;
import org.example.eclincprojet.repository.SpecialiteRepository;

import java.util.List;

public class SpecialiteRepositoryImpl implements SpecialiteRepository {

    public Specialite createSpecialite(Specialite specialite) {
        EntityManager en = JPAUtil.getEntityManager();
        EntityTransaction tx = en.getTransaction();
        try {
            tx.begin();
            en.persist(specialite);
            tx.commit();
            return specialite;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            en.close();
        }
    }

    public Specialite findSpecialiteById(int id) {
        EntityManager en = JPAUtil.getEntityManager();
        try {
            return en.find(Specialite.class, id);
        } finally {
            en.close();
        }
    }

    public List<Specialite> findAllSpecialities() {
        EntityManager en = JPAUtil.getEntityManager();
        try {
            TypedQuery<Specialite> query = en.createQuery("SELECT s FROM Specialite s", Specialite.class);
            return query.getResultList();
        } finally {
            en.close();
        }
    }

    public void deleteSpecialite(int id) {
        EntityManager en = JPAUtil.getEntityManager();
        EntityTransaction tx = en.getTransaction();
        try {
            tx.begin();
            Specialite specialite = en.find(Specialite.class, id);
            if (specialite != null) {
                en.remove(specialite);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            en.close();
        }
    }
    public Specialite updateSpecialite(Specialite specialite)
    {
        EntityManager en = JPAUtil.getEntityManager();
        EntityTransaction tx = en.getTransaction();
        try {
            tx.begin();
            Specialite updated = en.merge(specialite);
            tx.commit();
            return updated;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            en.close();
        }
    }
}
