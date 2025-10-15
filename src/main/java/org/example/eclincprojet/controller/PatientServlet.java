package org.example.eclincprojet.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.eclincprojet.service.AuthService;

import java.io.IOException;


@WebServlet("/patient/*")
public class PatientServlet extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
       String path =  req.getPathInfo();
       System.out.println(path);

       if("/dashboard".equals(path))
       {
           RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/home.jsp");
           requestDispatcher.forward(req,resp);
       }
        else if("/profile".equals(path))
        {
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/profile.jsp");
            requestDispatcher.forward(req,resp);
        }
        else if("/appointement".equals(path))
       {
           RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/rendez-vous.jsp");
           requestDispatcher.forward(req,resp);
       }


    }



    }
