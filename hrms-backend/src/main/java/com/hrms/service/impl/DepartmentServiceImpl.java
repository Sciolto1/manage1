package com.hrms.service.impl;

import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Department;
import com.hrms.repository.DepartmentRepository;
import com.hrms.service.DepartmentService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class DepartmentServiceImpl implements DepartmentService {

    private final DepartmentRepository departmentRepository;

    public DepartmentServiceImpl(DepartmentRepository departmentRepository) {
        this.departmentRepository = departmentRepository;
    }

    @Override
    public ResponseDTO<List<Department>> list() {
        List<Department> departments = departmentRepository.findByStatus(1);
        return ResponseDTO.success(departments);
    }

    @Override
    public ResponseDTO<Department> getById(Integer id) {
        Optional<Department> deptOpt = departmentRepository.findById(id);
        if (deptOpt.isEmpty()) {
            return ResponseDTO.error(404, "Department not found");
        }
        return ResponseDTO.success(deptOpt.get());
    }

    @Override
    @Transactional
    public ResponseDTO<?> create(Department department) {
        if (departmentRepository.existsByDepartmentName(department.getDepartmentName())) {
            return ResponseDTO.error(400, "Department name already exists");
        }
        departmentRepository.save(department);
        return ResponseDTO.success("Department created successfully");
    }

    @Override
    @Transactional
    public ResponseDTO<?> update(Integer id, Department department) {
        Optional<Department> deptOpt = departmentRepository.findById(id);
        if (deptOpt.isEmpty()) {
            return ResponseDTO.error(404, "Department not found");
        }

        Department existing = deptOpt.get();
        if (!existing.getDepartmentName().equals(department.getDepartmentName()) &&
            departmentRepository.existsByDepartmentName(department.getDepartmentName())) {
            return ResponseDTO.error(400, "Department name already exists");
        }

        existing.setDepartmentName(department.getDepartmentName());
        existing.setDescription(department.getDescription());
        existing.setLevel(department.getLevel());
        existing.setManager(department.getManager());
        departmentRepository.save(existing);

        return ResponseDTO.success("Department updated successfully");
    }

    @Override
    @Transactional
    public ResponseDTO<?> delete(Integer id) {
        Optional<Department> deptOpt = departmentRepository.findById(id);
        if (deptOpt.isEmpty()) {
            return ResponseDTO.error(404, "Department not found");
        }
        Department department = deptOpt.get();
        department.setStatus(0);
        departmentRepository.save(department);
        return ResponseDTO.success("Department deleted successfully");
    }
}