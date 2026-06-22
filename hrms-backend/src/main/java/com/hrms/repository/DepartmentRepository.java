package com.hrms.repository;

import com.hrms.entity.Department;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface DepartmentRepository extends JpaRepository<Department, Integer> {

    List<Department> findByStatus(Integer status);

    List<Department> findByParentDepartmentId(Integer parentId);

    boolean existsByDepartmentName(String departmentName);
}