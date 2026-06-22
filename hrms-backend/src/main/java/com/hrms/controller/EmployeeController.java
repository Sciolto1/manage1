package com.hrms.controller;

import com.hrms.dto.ResponseDTO;
import com.hrms.service.EmployeeService;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/employees")
public class EmployeeController {

    private final EmployeeService employeeService;

    public EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }

    @GetMapping
    public ResponseDTO<?> getAllEmployees() {
        return employeeService.getAllEmployees();
    }

    @GetMapping("/{id}")
    public ResponseDTO<?> getEmployeeById(@PathVariable Integer id) {
        return employeeService.getEmployeeById(id);
    }

    @GetMapping("/search")
    public ResponseDTO<?> searchEmployees(
            @RequestParam(required = false) String name,
            @RequestParam(required = false) Integer departmentId,
            @RequestParam(required = false) Integer positionId) {
        return employeeService.searchEmployees(name, departmentId, positionId);
    }

    @PostMapping
    public ResponseDTO<?> createEmployee(@RequestBody Object employeeDTO) {
        return employeeService.createEmployee(employeeDTO);
    }

    @PutMapping("/{id}")
    public ResponseDTO<?> updateEmployee(@PathVariable Integer id, @RequestBody Object employeeDTO) {
        return employeeService.updateEmployee(id, employeeDTO);
    }

    @DeleteMapping("/{id}")
    public ResponseDTO<?> deleteEmployee(@PathVariable Integer id) {
        return employeeService.deleteEmployee(id);
    }

    @GetMapping("/departments")
    public ResponseDTO<?> getAllDepartments() {
        return employeeService.getAllDepartments();
    }

    @GetMapping("/positions")
    public ResponseDTO<?> getAllPositions() {
        return employeeService.getAllPositions();
    }
}