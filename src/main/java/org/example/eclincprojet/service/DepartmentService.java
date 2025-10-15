package org.example.eclincprojet.service;

import org.example.eclincprojet.dto.request.DepartmentDTO;
import org.example.eclincprojet.dto.response.DepartmentDtoResponse;
import org.example.eclincprojet.entity.Department;
import org.example.eclincprojet.mapper.DepartmentMapper;
import org.example.eclincprojet.repository.DepartmentRepository;
import org.example.eclincprojet.repository.impl.DepartmentRepositoryImpl;

import java.util.List;
import java.util.stream.Collectors;

public class DepartmentService {

    private DepartmentRepository departmentRepository;

    public DepartmentService() {
        this.departmentRepository = new DepartmentRepositoryImpl();
    }

    public DepartmentDtoResponse createDepartment(DepartmentDTO departmentDTO) {
        Department department = DepartmentMapper.toEntity(departmentDTO);
        Department saved = this.departmentRepository.createDepartment(department);
        return DepartmentMapper.toDTOResponse(saved);
    }

    public DepartmentDtoResponse getDepartmentById(int id) {
        Department department = this.departmentRepository.findDepartmentById(id);
        return DepartmentMapper.toDTOResponse(department);
    }

    public List<DepartmentDtoResponse> getAllDepartments() {
        List<Department> departments = this.departmentRepository.findAllDepartments();
        return departments.stream()
                .map(DepartmentMapper::toDTOResponse)
                .collect(Collectors.toList());
    }

        public DepartmentDtoResponse updateDepartment(DepartmentDTO departmentDTO) {
           Department department = this.departmentRepository.findDepartmentById(departmentDTO.getId());
           if(department != null)
           {
               if(departmentDTO.getNom() != null) {
                   department.setNom(departmentDTO.getNom());
               }
               if(departmentDTO.getDescription() != null) {
                   department.setDescription(departmentDTO.getDescription());
               }
            Department departmentUpdated  =  this.departmentRepository.updateDepartment(department);
            return DepartmentMapper.toDTOResponse(departmentUpdated);
            }
           else
           {
               throw new RuntimeException("Department not found");

           }
        }

    public void deleteDepartment(int id) {
        this.departmentRepository.deleteDepartment(id);
    }
}
