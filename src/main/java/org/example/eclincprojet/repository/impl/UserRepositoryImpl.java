package org.example.eclincprojet.repository.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.dto.request.UserDTO;
import org.example.eclincprojet.entity.Users;
import org.example.eclincprojet.enumeration.Role;
import org.example.eclincprojet.mapper.UserMapper;
import org.example.eclincprojet.repository.UserRepository;

import java.util.List;

public class UserRepositoryImpl implements UserRepository {

    @Override
    public Users createUser(UserDTO userDTO) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Users user = UserMapper.toEntity(userDTO);
            em.persist(user);
            tx.commit();
            return user;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public Users updateUser(UserDTO userDTO) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Users existing = em.find(Users.class, userDTO.getId());
            if (existing != null) {
                Users updatedData = UserMapper.toEntity(userDTO);
                existing.setNom(updatedData.getNom());
                existing.setPrenom(updatedData.getPrenom());
                existing.setEmail(updatedData.getEmail());
                existing.setPassword(updatedData.getPassword());
                existing.setRole(updatedData.getRole());
                existing.setActif(updatedData.getActif());
                existing.setUpdated_at(updatedData.getUpdated_at());
                em.merge(existing);
            }
            tx.commit();
            return existing;
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public void deleteUser(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = em.getTransaction();
        try {
            tx.begin();
            Users user = em.find(Users.class, id);
            if (user != null) {
                em.remove(user);
            }
            tx.commit();
        } catch (RuntimeException e) {
            if (tx.isActive()) tx.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public Users findUserById(int id) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.find(Users.class, id);
        } finally {
            em.close();
        }
    }

    public List<Users> findAllUsers() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Users> query = em.createQuery("SELECT u FROM Users u", Users.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Users> findAllStaff()
    {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            TypedQuery<Users> query = em.createQuery("SELECT u FROM Users u", Users.class);
            return query.getResultList().stream().filter(u -> u.getRole().equals(Role.STAFF)).toList();
        } finally {
            em.close();
        }
    }
}
