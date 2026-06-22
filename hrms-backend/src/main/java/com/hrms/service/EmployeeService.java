package com.hrms.service;

import com.hrms.dto.ResponseDTO;

public interface EmployeeService {
    
    ResponseDTO<?> getAllEmployees();
    
    ResponseDTO<?> getEmployeeById(Integer id);
    
    ResponseDTO<?> searchEmployees(String name, Integer departmentId, Integer positionId);
    
    ResponseDTO<?> createEmployee(Object employeeDTO);
    
    ResponseDTO<?> updateEmployee(Integer id, Object employeeDTO);
    
    ResponseDTO<?> deleteEmployee(Integer id);
    
    ResponseDTO<?> getAllDepartments();
    
    ResponseDTO<?> getAllPositions();
}