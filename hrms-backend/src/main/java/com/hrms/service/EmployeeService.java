package com.hrms.service;

import com.hrms.dto.EmployeeDTO;
import com.hrms.dto.ResponseDTO;
import org.springframework.data.domain.Page;

public interface EmployeeService {

    ResponseDTO<Page<EmployeeDTO>> list(String name, String employeeNo, Integer departmentId, Integer positionId, int page, int size);

    ResponseDTO<EmployeeDTO> getById(Integer id);

    ResponseDTO<?> create(EmployeeDTO dto);

    ResponseDTO<?> update(Integer id, EmployeeDTO dto);

    ResponseDTO<?> delete(Integer id);
}