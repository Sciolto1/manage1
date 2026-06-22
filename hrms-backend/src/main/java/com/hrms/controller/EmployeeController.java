package com.hrms.controller;

import com.hrms.dto.EmployeeDTO;
import com.hrms.dto.ResponseDTO;
import com.hrms.service.EmployeeService;
import org.springframework.data.domain.Page;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/employees")
public class EmployeeController {

    private final EmployeeService employeeService;

    public EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }

    @GetMapping
    public ResponseDTO<Page<EmployeeDTO>> list(
            @RequestParam(required = false) String name,
            @RequestParam(required = false) String employeeNo,
            @RequestParam(required = false) Integer departmentId,
            @RequestParam(required = false) Integer positionId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        return employeeService.list(name, employeeNo, departmentId, positionId, page, size);
    }

    @GetMapping("/{id}")
    public ResponseDTO<EmployeeDTO> getById(@PathVariable Integer id) {
        return employeeService.getById(id);
    }

    @PostMapping
    public ResponseDTO<?> create(@RequestBody EmployeeDTO dto) {
        return employeeService.create(dto);
    }

    @PutMapping("/{id}")
    public ResponseDTO<?> update(@PathVariable Integer id, @RequestBody EmployeeDTO dto) {
        return employeeService.update(id, dto);
    }

    @DeleteMapping("/{id}")
    public ResponseDTO<?> delete(@PathVariable Integer id) {
        return employeeService.delete(id);
    }
}