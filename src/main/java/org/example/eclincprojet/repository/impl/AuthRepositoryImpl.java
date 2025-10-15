package org.example.eclincprojet.repository.impl;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.NoResultException;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Patient;
import org.example.eclincprojet.entity.Users;
import org.example.eclincprojet.repository.AuthRepository;
import org.example.eclincprojet.util.PasswordCrypt;

public class AuthRepositoryImpl implements AuthRepository {

    public EntityManager en = null;
    public EntityTransaction tx = null;




    public Patient RegisterPatient(Patient patient)
    {
        String passwordHashed = PasswordCrypt.hashPassword(patient.getPassword());
        patient.setPassword(passwordHashed);
        try
        {
            en =  JPAUtil.getEntityManager();
            tx = en.getTransaction();
            tx.begin();
            en.persist(patient);
            tx.commit();
            return patient;
        }
        catch (RuntimeException e)
        {
            assert tx != null;
            if(tx.isActive())
            {
                tx.rollback();
            }
            throw new RuntimeException(e.getMessage());
        }
        finally {
            assert en != null;
            en.close();
        }
    }

    public Boolean checkEmailAndPassword(String email,String password)
    {
        try
        {
            en =  JPAUtil.getEntityManager();
            Users user = (Users) en.createQuery("SELECT u FROM Users u WHERE u.email = :email").setParameter("email",email).getSingleResult();

            System.out.println("Email: '" + email + "'");
            System.out.println("Password input: '" + password + "'");
            System.out.println("DB hash: '" + user.getPassword() + "'");
            return PasswordCrypt.checkpassword(password,user.getPassword());
        }
        catch (NoResultException e)
        {
            return false;
        }
        catch (RuntimeException e)
        {
            throw new RuntimeException("Error lors selecting data" + e.getMessage());
        }

        finally {
            if(en != null && en.isOpen()) en.close();
        }
    }

    public Users GetUserByEmail(String email)
    {
        try
        {
            en = JPAUtil.getEntityManager();

            return en.createQuery("SELECT u FROM Users u WHERE u.email = :email", Users.class).setParameter("email",email).getSingleResult();
        }
        catch (RuntimeException e)
        {
            throw new RuntimeException("Error lors selecting data" + e.getMessage());
        }
        finally {
            en.close();
        }
    }
}
