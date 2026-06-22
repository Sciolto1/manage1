package com.hrms.repository;

import com.hrms.entity.Employee;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EmployeeRepository extends JpaRepository<Employee, Integer> {
    
    List<Employee> findByStatus(Integer status);
    
    List<Employee> findByDeptId(Integer deptId);
    
    @Query("SELECT e FROM Employee e WHERE e.status = 1 AND " +
           "(:name IS NULL OR e.name LIKE %:name%) AND " +
           "(:deptId IS NULL OR e.deptId = :deptId)")
    List<Employee> searchEmployees(
            @Param("name") String name,
            @Param("deptId") Integer deptId
    );
    
    boolean existsByEmpNo(String empNo);
    
    boolean existsByIdCard(String idCard);
}