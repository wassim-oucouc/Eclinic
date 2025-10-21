package org.example.eclincprojet.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.eclincprojet.dto.request.PatientDTO;
import org.example.eclincprojet.dto.response.PatientDtoResponse;
import org.example.eclincprojet.dto.response.UserDtoResponse;
import org.example.eclincprojet.enumeration.Role;
import org.example.eclincprojet.service.AuthService;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.util.Date;


@WebServlet(value = "/auth")
public class AuthServlet extends HttpServlet {
    private AuthService authService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        this.authService = new AuthService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/auth/Auth.jsp");
        requestDispatcher.forward(req,resp);
    }


    protected void login(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email").trim().toLowerCase();
        String password = req.getParameter("password").trim();

        boolean check = this.authService.checkEmailAndPassword(email, password);

        if (check) {
            UserDtoResponse userDtoResponse = this.authService.getUserByEmail(email);
            HttpSession session = req.getSession();
            session.setAttribute("id", userDtoResponse.getId());
            session.setAttribute("prenom", userDtoResponse.getPrenom());
            session.setAttribute("nom", userDtoResponse.getNom());
            session.setAttribute("email", userDtoResponse.getEmail());
            session.setAttribute("role", userDtoResponse.getRole());

            switch (userDtoResponse.getRole().name()) {
                case "ADMIN":
                    resp.sendRedirect("/admin/dashboard");
                    break;
                case "PATIENT":
                    resp.sendRedirect("/patient/docteurs");
                    break;
                case "STAFF":
                    resp.sendRedirect("/staff/dashboard");
                    break;
                case "DOCTOR":
                    resp.sendRedirect("/doctor/availability");
                    break;
                default:
                    resp.sendRedirect("/auth");
                    break;
            }
        } else {
            HttpSession session = req.getSession();
            session.setAttribute("error", "Email ou mot de passe incorrect.");
            resp.sendRedirect(req.getContextPath() + "/auth");
        }
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String path = req.getParameter("action");

     if("login".equals(path))
     {
         login(req,resp);
     }
     else if("register".equals(path)){
         register(req, resp);
     }


    }

    protected void register (HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        String prenom = req.getParameter("Prenom");
        String nom = req.getParameter("nom");
        String email = req.getParameter("email");
        String sex = req.getParameter("sex");
        String telephone = req.getParameter("telephone");
        String adresse = req.getParameter("adresse");
        String cin = req.getParameter("cin");
        String DateString = req.getParameter("date");
        Date naissance = null;
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            naissance = sdf.parse(DateString);
        } catch (Exception e) {
            e.printStackTrace();
        }
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmpassword");


        PatientDTO patientDTO = new PatientDTO();
        patientDTO.setPrenom(prenom);
        patientDTO.setNom(nom);
        patientDTO.setEmail(email);
        patientDTO.setPassword(password);
        patientDTO.setAdresse(adresse);
        patientDTO.setCin(cin);
        patientDTO.setRole(Role.PATIENT);
        patientDTO.setSex(sex);
        patientDTO.setNaissance(naissance);
        patientDTO.setTelephone(telephone);
        patientDTO.setActif(true);
        patientDTO.setCreated_at(LocalDate.now());
        patientDTO.setUpdated_at(LocalDate.now());



        PatientDtoResponse patientDtoResponse = this.authService.RegisterPatient(patientDTO);

        if(patientDtoResponse != null) {
            req.getSession().setAttribute("successMessage", "Registration successful! Please log in.");
            resp.sendRedirect("/auth");
        }
    }
    }

