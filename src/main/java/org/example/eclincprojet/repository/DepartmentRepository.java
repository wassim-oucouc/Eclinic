package org.example.eclincprojet.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.TypedQuery;
import org.example.eclincprojet.config.JPAUtil;
import org.example.eclincprojet.entity.Department;

import java.util.List;

public interface DepartmentRepository {

    public Department createDepartment(Department department);

    public Department findDepartmentById(int id);

    public List<Department> findAllDepartments();

    public Department updateDepartment(Department department);

    public void deleteDepartment(int id);
}
