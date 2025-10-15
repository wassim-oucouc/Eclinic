package org.example.eclincprojet;

import jakarta.persistence.Entity;
import jakarta.persistence.EntityManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.eclipse.persistence.internal.jpa.EntityManagerImpl;
import org.example.eclincprojet.config.JPAUtil;

import java.io.IOException;
import java.io.PrintWriter;


@WebServlet(value = "/connection")
public class testConnectionDataBase extends HttpServlet {

    EntityManager en = JPAUtil.getEntityManager();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try
        {
            en.createNativeQuery("SELECT 1").getSingleResult();
            resp.setContentType("text/html");
            PrintWriter pw = resp.getWriter();
            pw.println("<h1>DataBase Connexion successo!</h1>");

        }
        catch (Exception e)
        {
            resp.setContentType("text/html");
            PrintWriter pw = resp.getWriter();
            pw.println("<h1>database not connected!</h1>");
        }




    }
}
