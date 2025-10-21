package org.example.eclincprojet.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.eclincprojet.dto.request.AvailibilityDTO;
import org.example.eclincprojet.dto.request.DepartmentDTO;
import org.example.eclincprojet.dto.request.DoctorDTO;
import org.example.eclincprojet.dto.request.SpécialitéDTO;
import org.example.eclincprojet.dto.response.AvailibilityDtoResponse;
import org.example.eclincprojet.dto.response.DepartmentDtoResponse;
import org.example.eclincprojet.dto.response.DoctorDtoResponse;
import org.example.eclincprojet.dto.response.SpécialitéDtoResponse;
import org.example.eclincprojet.entity.Availibility;
import org.example.eclincprojet.entity.Doctor;
import org.example.eclincprojet.service.AvailibilityService;
import org.example.eclincprojet.service.DepartmentService;
import org.example.eclincprojet.service.DoctorService;
import org.example.eclincprojet.service.SpecialiteService;

import java.io.IOException;
import java.sql.Time;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;


@WebServlet("/doctor/*")
public class DoctorServlet extends HttpServlet {

    public AvailibilityService availiblityService;
    public DoctorService doctorService;
    public SpecialiteService specialiteService;
    public DepartmentService departmentService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        this.availiblityService = new AvailibilityService();
        this.doctorService = new DoctorService();
        this.specialiteService = new SpecialiteService();
        this.departmentService = new DepartmentService();
    }


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        List<AvailibilityDtoResponse> availibilityDtoResponse = this.availiblityService.getAllAvailibilities();
        req.setAttribute("Availibilities", availibilityDtoResponse);
        if ("/availability".equals(path)) {
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/doctor/availability.jsp");
            requestDispatcher.forward(req, resp);
        }
        if ("delete".equals(req.getParameter("action"))) {
            int id = Integer.parseInt(req.getParameter("id"));
            this.availiblityService.deleteAvailibility(id);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String path = req.getParameter("action");

        if ("create".equals(path)) {
            createAvailibility(req, resp);
        }

        if("updateAvailability".equals(path))
        {
            updateAvailibility(req,resp);
        }
    }

    protected void createAvailibility(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String jour = req.getParameter("jour");
        String startTimeStr = req.getParameter("startTime");
        String endTimeStr = req.getParameter("endTime");

        Object doctorIdObj = req.getSession().getAttribute("id");
        if (doctorIdObj == null) {
            resp.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Doctor not logged in");
            return;
        }

        int doctorId = Integer.parseInt(doctorIdObj.toString());

        Doctor doctor = this.doctorService.getDoctorEntityById(doctorId);
        if (doctor == null) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Doctor not found");
            return;
        }

        LocalTime startTime = LocalTime.parse(startTimeStr);
        LocalTime endTime = LocalTime.parse(endTimeStr);

        SpécialitéDtoResponse specialiteResponse = this.specialiteService.findSpecialiteById(doctor.getSpecialite().getId());
        DepartmentDtoResponse departmentResponse = this.departmentService.getDepartmentById(specialiteResponse.getDepartmentDtoResponse().getId());

        DepartmentDTO departmentDTO = new DepartmentDTO();
        departmentDTO.setId(departmentResponse.getId());
        departmentDTO.setNom(departmentResponse.getNom());
        departmentDTO.setDescription(departmentResponse.getDescription());

        SpécialitéDTO specialiteDTO = new SpécialitéDTO();
        specialiteDTO.setId(specialiteResponse.getId());
        specialiteDTO.setNom(specialiteResponse.getNom());
        specialiteDTO.setDescription(specialiteResponse.getDescription());
        specialiteDTO.setDepartment(departmentDTO);

        DoctorDTO doctorDTO = new DoctorDTO();
        doctorDTO.setId(doctorId);
        doctorDTO.setNom(doctor.getNom());
        doctorDTO.setPrenom(doctor.getPrenom());
        doctorDTO.setEmail(doctor.getEmail());
        doctorDTO.setPassword(doctor.getPassword());
        doctorDTO.setCreated_at(doctor.getCreated_at());
        doctorDTO.setUpdated_at(doctor.getUpdated_at());
        doctorDTO.setActif(doctor.getActif());
        doctorDTO.setRole(doctor.getRole());
        doctorDTO.setTitle(doctor.getTitle());
        doctorDTO.setMatricule(doctor.getMatricule());
        doctorDTO.setSpecialite(specialiteDTO);

        AvailibilityDTO availibilityDTO = new AvailibilityDTO();
        availibilityDTO.setJour(jour);
        availibilityDTO.setHeureDebut(Time.valueOf(startTime));
        availibilityDTO.setHeureFin(Time.valueOf(endTime));
        availibilityDTO.setDoctorDTO(doctorDTO);
        availibilityDTO.setValidité(true);

        this.availiblityService.createAvailibility(availibilityDTO);

        resp.sendRedirect(req.getContextPath() + "/doctor/availability");
    }

    protected void updateAvailibility(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
        {
            String jour = req.getParameter("jour");
            String startTimeStr = req.getParameter("startTime");
            String endTimeStr = req.getParameter("endTime");
            int availibilityId = Integer.parseInt(req.getParameter("id"));



            LocalTime startTime = LocalTime.parse(startTimeStr);
            LocalTime endTime = LocalTime.parse(endTimeStr);

            Object doctorIdObj = req.getSession().getAttribute("id");
            if (doctorIdObj == null) {
                resp.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Doctor not logged in");
                return;
            }

            int doctorId = Integer.parseInt(doctorIdObj.toString());

            Doctor doctor = this.doctorService.getDoctorEntityById(doctorId);

          Availibility availibility =   this.availiblityService.findAvailibilityById(availibilityId);

          availibility.setJour(jour);
          availibility.setHeureDebut(Time.valueOf(startTime));
          availibility.setHeureFin(Time.valueOf(endTime));

            DepartmentDTO departmentDTO = new DepartmentDTO();
            departmentDTO.setId(availibility.getDoctor().getSpecialite().getDepartment().getId());
            departmentDTO.setNom(availibility.getDoctor().getSpecialite().getDepartment().getNom());
            departmentDTO.setDescription(availibility.getDoctor().getSpecialite().getDepartment().getDescription());

            SpécialitéDTO specialiteDTO = new SpécialitéDTO();
            specialiteDTO.setId(availibility.getDoctor().getSpecialite().getId());
            specialiteDTO.setNom(availibility.getDoctor().getSpecialite().getNom());
            specialiteDTO.setDescription(availibility.getDoctor().getSpecialite().getDescription());
            specialiteDTO.setDepartment(departmentDTO);

            DoctorDTO doctorDTO = new DoctorDTO();
            doctorDTO.setId(doctorId);
            doctorDTO.setNom(doctor.getNom());
            doctorDTO.setPrenom(doctor.getPrenom());
            doctorDTO.setEmail(doctor.getEmail());
            doctorDTO.setPassword(doctor.getPassword());
            doctorDTO.setCreated_at(doctor.getCreated_at());
            doctorDTO.setUpdated_at(doctor.getUpdated_at());
            doctorDTO.setActif(doctor.getActif());
            doctorDTO.setRole(doctor.getRole());
            doctorDTO.setTitle(doctor.getTitle());
            doctorDTO.setMatricule(doctor.getMatricule());
            doctorDTO.setSpecialite(specialiteDTO);

            AvailibilityDTO availibilityDTO = new AvailibilityDTO();
            availibilityDTO.setId(availibilityId);
            availibilityDTO.setJour(jour);
            availibilityDTO.setHeureDebut(Time.valueOf(startTime));
            availibilityDTO.setHeureFin(Time.valueOf(endTime));
            availibilityDTO.setDoctorDTO(doctorDTO);
            availibilityDTO.setValidité(true);

            this.availiblityService.updateAvailibility(availibilityDTO);
            resp.sendRedirect(req.getContextPath() + "/doctor/availability");



        }
    }

