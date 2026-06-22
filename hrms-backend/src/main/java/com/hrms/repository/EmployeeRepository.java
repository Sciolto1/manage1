package com.hrms.repository;

import com.hrms.entity.Employee;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EmployeeRepository extends JpaRepository<Employee, Integer> {

    Page<Employee> findByStatus(Integer status, Pageable pageable);

    @Query("SELECT e FROM Employee e WHERE e.status = 1 AND " +
           "(:name IS NULL OR e.name LIKE %:name%) AND " +
           "(:employeeNo IS NULL OR e.employeeNo LIKE %:employeeNo%) AND " +
           "(:departmentId IS NULL OR e.department.departmentId = :departmentId) AND " +
           "(:positionId IS NULL OR e.position.positionId = :positionId)")
    Page<Employee> findByConditions(
            @Param("name") String name,
            @Param("employeeNo") String employeeNo,
            @Param("departmentId") Integer departmentId,
            @Param("positionId") Integer positionId,
            Pageable pageable);

    @Query("SELECT e FROM Employee e WHERE e.status = 1 AND e.department.departmentId = :departmentId")
    List<Employee> findByDepartmentId(@Param("departmentId") Integer departmentId);

    boolean existsByEmployeeNo(String employeeNo);
}