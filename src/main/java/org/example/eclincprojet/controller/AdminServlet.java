package org.example.eclincprojet.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.eclincprojet.dto.request.DepartmentDTO;
import org.example.eclincprojet.dto.request.DoctorDTO;
import org.example.eclincprojet.dto.request.SpécialitéDTO;
import org.example.eclincprojet.dto.request.UserDTO;
import org.example.eclincprojet.dto.response.DepartmentDtoResponse;
import org.example.eclincprojet.dto.response.DoctorDtoResponse;
import org.example.eclincprojet.dto.response.SpécialitéDtoResponse;
import org.example.eclincprojet.dto.response.UserDtoResponse;
import org.example.eclincprojet.entity.Department;
import org.example.eclincprojet.entity.Specialite;
import org.example.eclincprojet.enumeration.Role;
import org.example.eclincprojet.mapper.DepartmentMapper;
import org.example.eclincprojet.service.DepartmentService;
import org.example.eclincprojet.service.DoctorService;
import org.example.eclincprojet.service.SpecialiteService;
import org.example.eclincprojet.service.UserService;
import org.example.eclincprojet.util.PasswordCrypt;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;


@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {

    private DepartmentService departmentService;
    private SpecialiteService specialiteService;
    private DoctorService doctorService;
    private UserService userService;



    @Override
    public void init(ServletConfig config) throws ServletException
    {
        this.departmentService = new DepartmentService();
        this.specialiteService = new SpecialiteService();
        this.doctorService = new DoctorService();
        this.userService = new UserService();
    }
    @Override
   protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        String action = req.getParameter("action");
        String paramPath = req.getParameter("type");
        System.out.println(path);

        if("/dashboard".equals(path))
        {
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/admin/home.jsp");
            requestDispatcher.forward(req,resp);
        }
        else if("/department".equals(path))
        {
            List<DepartmentDtoResponse> departmentDtoResponse =  this.departmentService.getAllDepartments();
            req.setAttribute("departements",departmentDtoResponse);
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/admin/department.jsp");
            requestDispatcher.forward(req,resp);
        }
        else if("/specialite".equals(path))
        {
            List<DepartmentDtoResponse> departmentDtoResponse =  this.departmentService.getAllDepartments();
            List<SpécialitéDtoResponse> specialities  =  this.specialiteService.getAllSpecialities();
           req.setAttribute("specialities",specialities);
           req.setAttribute("departments",departmentDtoResponse);
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/admin/specialite.jsp");
            requestDispatcher.forward(req,resp);

        }
        else if("/accounts".equals(path))
        {
            List<DoctorDtoResponse> doctorDtoResponse = this.doctorService.getAllDoctors();
            System.out.println(doctorDtoResponse.toString());
            List<UserDtoResponse> userDtoResponses = this.userService.findAllUsers();
            req.setAttribute("doctors",doctorDtoResponse);
            req.setAttribute("users",userDtoResponses);
            if("createForm".equals(action) && "DOCTOR".equals(paramPath))
            {
                List<SpécialitéDtoResponse> specialities  =  this.specialiteService.getAllSpecialities();
                req.setAttribute("specialities",specialities);
                RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/admin/form-doctor-create.jsp");
                requestDispatcher.forward(req,resp);
            }
           else  if("createForm".equals(action) && "STAFF".equals(paramPath))
            {
                RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/admin/form-staff-create.jsp");
                requestDispatcher.forward(req, resp);
            }
            else {
                RequestDispatcher requestDispatcher = req.getRequestDispatcher("/WEB-INF/jsp/admin/gestion-compte.jsp");
                requestDispatcher.forward(req, resp);
            }
        }

    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
        {
          String action = req.getParameter("action");
            String paramPath = req.getParameter("type");



            if("AddDepartment".equals(action))
          {
              resp.getWriter().write("hello");
              this.addDepartment(req,resp);
          }
          else if("EditDepartment".equals(action))
          {
              this.editDepartement(req,resp);
          }
          else if("DeleteDepartment".equals(action))
          {
              deleteDepartment(req,resp);
          }
          else if("AddSpecialite".equals(action))
          {
              this.addSpecialite(req,resp);
          }
          else if("EditSpecialite".equals(action))
          {
              this.updateSpectialite(req,resp);
          }
          else if("DeleteSpecialite".equals(action))
          {
              this.deleteSpecialite(req,resp);
          }
          else if("create".equals(action) && "DOCTOR".equals(paramPath))
          {
              this.addDoctor(req,resp);
          }
          else if("create".equals(action) && "STAFF".equals(paramPath))
          {
              this.addStaff(req,resp);
          }




    }

    protected void addSpecialite(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        String NomSpecialite = req.getParameter("specialiteName");
        String specialiteDescription  = req.getParameter("specialiteDescription");
        int departmentId = Integer.parseInt(req.getParameter("departmentId"));

        DepartmentDtoResponse department = this.departmentService.getDepartmentById(departmentId);

        DepartmentDTO departmentDTO = new DepartmentDTO();
        departmentDTO.setId(departmentId);
        departmentDTO.setNom(department.getNom());
        departmentDTO.setDescription(department.getDescription());

        SpécialitéDTO spécialitéDTO = new SpécialitéDTO();
        spécialitéDTO.setNom(NomSpecialite);
        spécialitéDTO.setDescription(specialiteDescription);
        spécialitéDTO.setDepartment(departmentDTO);
        this.specialiteService.createSpecialite(spécialitéDTO);
        resp.sendRedirect("/admin/specialite");
    }


    protected void addDoctor(HttpServletRequest req, HttpServletResponse resp)throws ServletException, IOException
    {
        String PrenomDoctor = req.getParameter("prenom");
        String NomDoctor = req.getParameter("nom");
        String email =  req.getParameter("email");
        String password = req.getParameter("motDePasse");
        String matricule = req.getParameter("matricule");
        String titre = req.getParameter("titre");
        int specialiteId = Integer.parseInt(req.getParameter("specialiteId"));


        SpécialitéDtoResponse specialite =  this.specialiteService.findSpecialiteById(specialiteId);
        System.out.println(specialite.toString());
        DepartmentDtoResponse departmentDtoResponse = this.departmentService.getDepartmentById(specialite.getDepartmentDtoResponse().getId());
        System.out.println(departmentDtoResponse.toString());


        DepartmentDTO departmentDTO = new DepartmentDTO();
        departmentDTO.setId(departmentDtoResponse.getId());
        departmentDTO.setNom(departmentDtoResponse.getNom());
        departmentDTO.setDescription(departmentDtoResponse.getDescription());

        SpécialitéDTO spécialitéDTO = new SpécialitéDTO();
        spécialitéDTO.setId(specialite.getId());
        spécialitéDTO.setNom(specialite.getNom());
        spécialitéDTO.setDescription(specialite.getDescription());
        spécialitéDTO.setDepartment(departmentDTO);
        System.out.println(spécialitéDTO);


        DoctorDTO doctorDTO = new DoctorDTO();
        doctorDTO.setPrenom(PrenomDoctor);
        doctorDTO.setNom(NomDoctor);
        doctorDTO.setEmail(email);
        doctorDTO.setRole(Role.DOCTOR);
        doctorDTO.setActif(true);
        doctorDTO.setCreated_at(LocalDate.now());
        doctorDTO.setUpdated_at(LocalDate.now());
        doctorDTO.setPassword(PasswordCrypt.hashPassword(password));
        doctorDTO.setSpecialite(spécialitéDTO);
        doctorDTO.setMatricule(matricule);
        doctorDTO.setTitle(titre);

        this.doctorService.createDoctor(doctorDTO);

        resp.sendRedirect("/admin/accounts");


    }

    protected void addStaff(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {

        String prenom = req.getParameter("prenom");
        String nom = req.getParameter("nom");
        String email = req.getParameter("email");
        String password = req.getParameter("motDePasse");

        UserDTO userDTO = new UserDTO();
        userDTO.setNom(nom);
        userDTO.setPrenom(prenom);
        userDTO.setEmail(email);
        userDTO.setPassword(PasswordCrypt.hashPassword(password));
        userDTO.setRole(Role.STAFF);
        userDTO.setCreated_at(LocalDate.now());
        userDTO.setUpdated_at(LocalDate.now());

        this.userService.createUser(userDTO);

        resp.sendRedirect("/admin/accounts");
    }
    protected void updateSpectialite(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        String NomSpecialite = req.getParameter("specialiteNameEdit");
        String specialiteDescription  = req.getParameter("specialiteDescriptionEdit");
        int departmentId = Integer.parseInt(req.getParameter("departmentIdEdit"));
        int specialiteId = Integer.parseInt(req.getParameter("specialiteIdEdit"));
        DepartmentDtoResponse department = this.departmentService.getDepartmentById(departmentId);

        DepartmentDTO departmentDTO = new DepartmentDTO();
        departmentDTO.setId(departmentId);
        departmentDTO.setNom(department.getNom());
        departmentDTO.setDescription(department.getDescription());

        SpécialitéDTO spécialitéDTO = new SpécialitéDTO();
        spécialitéDTO.setId(specialiteId);
        spécialitéDTO.setNom(NomSpecialite);
        spécialitéDTO.setDescription(specialiteDescription);
        spécialitéDTO.setDepartment(departmentDTO);
        this.specialiteService.updateSpecialite(spécialitéDTO);

        resp.sendRedirect("/admin/specialite");

    }

    protected void deleteSpecialite(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        int id = Integer.parseInt(req.getParameter("specialiteIdDelete"));
        this.specialiteService.deletespecialite(id);
        resp.sendRedirect("/admin/specialite");

    }

        protected void addDepartment(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        String nomDepartment = req.getParameter("departmentName");
        String description = req.getParameter("departmentDescription");

        DepartmentDTO departmentDTO = new DepartmentDTO();
        departmentDTO.setNom(nomDepartment);
        departmentDTO.setDescription(description);

        DepartmentDtoResponse response = departmentService.createDepartment(departmentDTO);

        req.setAttribute("message", "Department created with ID: " + response.getId());

        List<DepartmentDtoResponse> departments = departmentService.getAllDepartments();
        req.setAttribute("departments", departments);
        resp.sendRedirect("/admin/department");

    }

    protected void deleteDepartment(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException
    {
        int id = Integer.parseInt(req.getParameter("departmentIdDelete"));
        this.departmentService.deleteDepartment(id);
        resp.sendRedirect("/admin/department");

    }

    protected void editDepartement(HttpServletRequest req, HttpServletResponse resp)throws ServletException, IOException
    {
        int departmentId = Integer.parseInt(req.getParameter("departmentIdEdit"));
        String nameUpdate = req.getParameter("departmentNameEdit");
        String descriptionUpdate = req.getParameter("departmentDescriptionEdit");

        DepartmentDTO departmentDTO = new DepartmentDTO();
        departmentDTO.setId(departmentId);
        departmentDTO.setNom(nameUpdate);
        departmentDTO.setDescription(descriptionUpdate);


        this.departmentService.updateDepartment(departmentDTO);

        resp.sendRedirect("/admin/department");


        System.out.println("test");



    }
}
