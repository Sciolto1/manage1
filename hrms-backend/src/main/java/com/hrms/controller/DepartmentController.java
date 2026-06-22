package com.hrms.controller;

import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Department;
import com.hrms.service.DepartmentService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/departments")
public class DepartmentController {

    private final DepartmentService departmentService;

    public DepartmentController(DepartmentService departmentService) {
        this.departmentService = departmentService;
    }

    @GetMapping
    public ResponseDTO<List<Department>> list() {
        return departmentService.list();
    }

    @GetMapping("/{id}")
    public ResponseDTO<Department> getById(@PathVariable Integer id) {
        return departmentService.getById(id);
    }

    @PostMapping
    public ResponseDTO<?> create(@RequestBody Department department) {
        return departmentService.create(department);
    }

    @PutMapping("/{id}")
    public ResponseDTO<?> update(@PathVariable Integer id, @RequestBody Department department) {
        return departmentService.update(id, department);
    }

    @DeleteMapping("/{id}")
    public ResponseDTO<?> delete(@PathVariable Integer id) {
        return departmentService.delete(id);
    }
}