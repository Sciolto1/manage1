package com.hrms.service;

import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Department;
import com.hrms.entity.Position;

import java.util.List;

public interface DepartmentService {

    ResponseDTO<List<Department>> list();

    ResponseDTO<Department> getById(Integer id);

    ResponseDTO<?> create(Department department);

    ResponseDTO<?> update(Integer id, Department department);

    ResponseDTO<?> delete(Integer id);
}