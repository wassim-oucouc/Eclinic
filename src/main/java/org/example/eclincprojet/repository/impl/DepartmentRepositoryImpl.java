package org.example.eclincprojet.repository.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Department;
import org.example.eclincprojet.repository.DepartmentRepository;

import java.util.List;

public class DepartmentRepositoryImpl implements DepartmentRepository {

    public Department createDepartment(Department department) {
        EntityManager en = JPAUtil.getEntityManager();
        EntityTransaction tx = en.getTransaction();
        try {
            tx.begin();
            en.persist(department);
            tx.commit();
            return department;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            en.close();
        }
    }

    public Department findDepartmentById(int id) {
        EntityManager en = JPAUtil.getEntityManager();
        try {
            return en.find(Department.class, id);
        } finally {
            en.close();
        }
    }

    public List<Department> findAllDepartments() {
        EntityManager en = JPAUtil.getEntityManager();
        try {
            TypedQuery<Department> query = en.createQuery("SELECT d FROM Department d", Department.class);
            return query.getResultList();
        } finally {
            en.close();
        }
    }

    public Department updateDepartment(Department department) {
        EntityManager en = JPAUtil.getEntityManager();
        EntityTransaction tx = en.getTransaction();
        try {
            tx.begin();
            Department updated = en.merge(department);
            tx.commit();
            return updated;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            en.close();
        }
    }

    public void deleteDepartment(int id) {
        EntityManager en = JPAUtil.getEntityManager();
        EntityTransaction tx = en.getTransaction();
        try {
            tx.begin();
            Department department = en.find(Department.class, id);
            if (department != null) {
                en.remove(department);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            en.close();
        }
    }
}
