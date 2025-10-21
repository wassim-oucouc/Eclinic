package org.example.eclincprojet.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.eclincprojet.dto.response.AvailibilityDtoResponse;
import org.example.eclincprojet.dto.response.DoctorDtoResponse;
import org.example.eclincprojet.dto.response.UserDtoResponse;
import org.example.eclincprojet.entity.*;
import org.example.eclincprojet.enumeration.Role;
import org.example.eclincprojet.mapper.DoctorMapper;
import org.example.eclincprojet.service.*;

import java.io.IOException;
import java.sql.Time;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Set;


@WebServlet("/patient/*")
public class PatientServlet extends HttpServlet {

    private DoctorService doctorService;
    private AvailibilityService availibilityService;
    private UserService userService;
    private AppointmentService appointmentService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        this.doctorService = new DoctorService();
        this.availibilityService = new AvailibilityService();
        this.userService = new UserService();
        this.appointmentService = new AppointmentService();


    }


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        System.out.println(path);

        if ("/dashboard".equals(path)) {
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/home.jsp");
            requestDispatcher.forward(req, resp);
        } else if ("/profile".equals(path)) {
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/profile.jsp");
            requestDispatcher.forward(req, resp);
        } else if ("/appointement".equals(path)) {
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/rendez-vous.jsp");
            requestDispatcher.forward(req, resp);
        } else if ("/docteurs".equals(path)) {
            List<DoctorDtoResponse> doctorDtoResponse = this.doctorService.getAllDoctors();
            req.setAttribute("docteurs", doctorDtoResponse);
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/listdocteurs.jsp");
            requestDispatcher.forward(req, resp);
        } else if ("/doctor/profile".equals(path)) {
            int doctorId = Integer.parseInt(req.getParameter("id"));
            DoctorDtoResponse doctorDtoResponse = this.doctorService.getDoctorById(doctorId);
            List<Availibility> availabilities = this.availibilityService.getAvailableDaysByIdDoctor(doctorId);
            Set<String> availableDates = new HashSet<>();
            for (Availibility avail : availabilities) {
                availableDates.add(avail.getJour().toUpperCase());
            }

            req.setAttribute("availableDates", availableDates);
            req.setAttribute("doctor", doctorDtoResponse);
            List<Availibility> availibility = this.availibilityService.getAvailableDaysByIdDoctor(doctorId);
            req.setAttribute("availibilities", availibility);
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/patient/profiledoctor.jsp");
            requestDispatcher.forward(req, resp);
        }

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
        {

            String action = req.getParameter("action");
            if ("confirmation".equals(action)) {
                createAppointment(req,resp);
            }
        }


        public void createAppointment (HttpServletRequest req, HttpServletResponse resp) throws
        ServletException, IOException
        {
            try {
                String idDoctor = req.getParameter("id");
                String jour = req.getParameter("jour");
                String heure = req.getParameter("heure");
                String motif = req.getParameter("motif");

                if (idDoctor == null || jour == null || heure == null) {
                    req.setAttribute("error", "Informations manquantes pour la création du rendez-vous.");
                    req.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(req, resp);
                    return;
                }

                int doctorId = Integer.parseInt(idDoctor);

                Integer patientId = (Integer) req.getSession().getAttribute("id");
                if (patientId == null) {
                    req.setAttribute("error", "Veuillez vous connecter pour prendre un rendez-vous.");
                    req.getRequestDispatcher("/WEB-INF/jsp/login.jsp").forward(req, resp);
                    return;
                }
                List<Availibility> availibility = availibilityService.getAvailabilityByDoctorAndDay(doctorId, jour);

                if (availibility.isEmpty()) {
                    req.setAttribute("error", "Le médecin n'est pas disponible ce jour-là.");

                }

                LocalTime heureRdv = LocalTime.parse(heure);

                Doctor doctor = this.doctorService.getDoctorEntityById(doctorId);

                Users patient = this.userService.findUserEntityById(patientId);


                Appointment appointment = new Appointment();
                appointment.setPatient(patient);
                appointment.setDoctor(doctor);
                appointment.setDate(Date.from(Instant.parse(jour)));
                appointment.setHeure(Time.valueOf(heureRdv));

                this.appointmentService.createAppointment(appointment);
                resp.sendRedirect("/patient/docteurs");


            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("error", "Une erreur est survenue lors de la création du rendez-vous.");
                req.getRequestDispatcher("/WEB-INF/jsp/error.jsp").forward(req, resp);
            }
        }
    }