package org.example.eclincprojet.repository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.NoResultException;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Patient;
import org.example.eclincprojet.entity.Users;
import org.example.eclincprojet.util.PasswordCrypt;




public interface AuthRepository {





    public Patient RegisterPatient(Patient patient);

    public Boolean checkEmailAndPassword(String email,String password);
    public Users GetUserByEmail(String email);





}
