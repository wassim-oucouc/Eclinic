package org.example.eclincprojet.config;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class  JPAUtil {



      public static final EntityManagerFactory em = Persistence.createEntityManagerFactory("eClinic");


    public static EntityManager getEntityManager()
    {
        return em.createEntityManager();
    }

    public static void close()
    {
        if(em.isOpen()) {
            em.close();
        }
    }
}
