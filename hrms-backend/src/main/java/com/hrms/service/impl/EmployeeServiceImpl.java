package com.hrms.service.impl;

import com.hrms.dto.EmployeeDTO;
import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Department;
import com.hrms.entity.Employee;
import com.hrms.entity.Position;
import com.hrms.repository.DepartmentRepository;
import com.hrms.repository.EmployeeRepository;
import com.hrms.repository.PositionRepository;
import com.hrms.service.EmployeeService;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Service
public class EmployeeServiceImpl implements EmployeeService {

    private final EmployeeRepository employeeRepository;
    private final DepartmentRepository departmentRepository;
    private final PositionRepository positionRepository;

    public EmployeeServiceImpl(EmployeeRepository employeeRepository,
                               DepartmentRepository departmentRepository,
                               PositionRepository positionRepository) {
        this.employeeRepository = employeeRepository;
        this.departmentRepository = departmentRepository;
        this.positionRepository = positionRepository;
    }

    @Override
    public ResponseDTO<Page<EmployeeDTO>> list(String name, String employeeNo, 
                                                Integer departmentId, Integer positionId, 
                                                int page, int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "createdAt"));
        Page<Employee> employeePage = employeeRepository.findByConditions(name, employeeNo, departmentId, positionId, pageable);
        
        Page<EmployeeDTO> dtoPage = employeePage.map(this::convertToDTO);
        return ResponseDTO.success(dtoPage);
    }

    @Override
    public ResponseDTO<EmployeeDTO> getById(Integer id) {
        Optional<Employee> employeeOpt = employeeRepository.findById(id);
        if (employeeOpt.isEmpty()) {
            return ResponseDTO.error(404, "Employee not found");
        }
        return ResponseDTO.success(convertToDTO(employeeOpt.get()));
    }

    @Override
    @Transactional
    public ResponseDTO<?> create(EmployeeDTO dto) {
        if (employeeRepository.existsByEmployeeNo(dto.getEmployeeNo())) {
            return ResponseDTO.error(400, "Employee number already exists");
        }

        Employee employee = new Employee();
        employee.setEmployeeNo(dto.getEmployeeNo());
        employee.setName(dto.getName());
        employee.setGender(dto.getGender());
        employee.setBirthDate(dto.getBirthDate());
        employee.setIdCard(dto.getIdCard());
        employee.setPhone(dto.getPhone());
        employee.setEmail(dto.getEmail());
        employee.setAddress(dto.getAddress());
        employee.setEducation(dto.getEducation());
        employee.setMajor(dto.getMajor());
        employee.setSkills(dto.getSkills());
        employee.setHireDate(dto.getHireDate());
        employee.setProbationEndDate(dto.getProbationEndDate());
        employee.setEmploymentType(dto.getEmploymentType());
        employee.setWorkStatus(dto.getWorkStatus());
        employee.setRemark(dto.getRemark());

        if (dto.getDepartmentId() != null) {
            departmentRepository.findById(dto.getDepartmentId()).ifPresent(employee::setDepartment);
        }
        if (dto.getPositionId() != null) {
            positionRepository.findById(dto.getPositionId()).ifPresent(employee::setPosition);
        }

        employeeRepository.save(employee);
        return ResponseDTO.success("Employee created successfully");
    }

    @Override
    @Transactional
    public ResponseDTO<?> update(Integer id, EmployeeDTO dto) {
        Optional<Employee> employeeOpt = employeeRepository.findById(id);
        if (employeeOpt.isEmpty()) {
            return ResponseDTO.error(404, "Employee not found");
        }

        Employee employee = employeeOpt.get();
        
        if (!employee.getEmployeeNo().equals(dto.getEmployeeNo()) && 
            employeeRepository.existsByEmployeeNo(dto.getEmployeeNo())) {
            return ResponseDTO.error(400, "Employee number already exists");
        }

        employee.setEmployeeNo(dto.getEmployeeNo());
        employee.setName(dto.getName());
        employee.setGender(dto.getGender());
        employee.setBirthDate(dto.getBirthDate());
        employee.setIdCard(dto.getIdCard());
        employee.setPhone(dto.getPhone());
        employee.setEmail(dto.getEmail());
        employee.setAddress(dto.getAddress());
        employee.setEducation(dto.getEducation());
        employee.setMajor(dto.getMajor());
        employee.setSkills(dto.getSkills());
        employee.setHireDate(dto.getHireDate());
        employee.setProbationEndDate(dto.getProbationEndDate());
        employee.setEmploymentType(dto.getEmploymentType());
        employee.setWorkStatus(dto.getWorkStatus());
        employee.setRemark(dto.getRemark());

        if (dto.getDepartmentId() != null) {
            departmentRepository.findById(dto.getDepartmentId()).ifPresent(employee::setDepartment);
        }
        if (dto.getPositionId() != null) {
            positionRepository.findById(dto.getPositionId()).ifPresent(employee::setPosition);
        }

        employeeRepository.save(employee);
        return ResponseDTO.success("Employee updated successfully");
    }

    @Override
    @Transactional
    public ResponseDTO<?> delete(Integer id) {
        Optional<Employee> employeeOpt = employeeRepository.findById(id);
        if (employeeOpt.isEmpty()) {
            return ResponseDTO.error(404, "Employee not found");
        }

        Employee employee = employeeOpt.get();
        employee.setStatus(0);
        employeeRepository.save(employee);
        
        return ResponseDTO.success("Employee deleted successfully");
    }

    private EmployeeDTO convertToDTO(Employee employee) {
        EmployeeDTO dto = new EmployeeDTO();
        dto.setEmployeeId(employee.getEmployeeId());
        dto.setEmployeeNo(employee.getEmployeeNo());
        dto.setName(employee.getName());
        dto.setGender(employee.getGender());
        dto.setBirthDate(employee.getBirthDate());
        dto.setIdCard(employee.getIdCard());
        dto.setPhone(employee.getPhone());
        dto.setEmail(employee.getEmail());
        dto.setAddress(employee.getAddress());
        dto.setEducation(employee.getEducation());
        dto.setMajor(employee.getMajor());
        dto.setSkills(employee.getSkills());
        dto.setHireDate(employee.getHireDate());
        dto.setProbationEndDate(employee.getProbationEndDate());
        dto.setEmploymentType(employee.getEmploymentType());
        dto.setWorkStatus(employee.getWorkStatus());
        dto.setRemark(employee.getRemark());

        if (employee.getDepartment() != null) {
            dto.setDepartmentId(employee.getDepartment().getDepartmentId());
            dto.setDepartmentName(employee.getDepartment().getDepartmentName());
        }
        if (employee.getPosition() != null) {
            dto.setPositionId(employee.getPosition().getPositionId());
            dto.setPositionName(employee.getPosition().getPositionName());
        }

        return dto;
    }
}