package com.hrms.service.impl;

import com.hrms.dto.ResponseDTO;
import com.hrms.entity.Department;
import com.hrms.entity.Employee;
import com.hrms.repository.DepartmentRepository;
import com.hrms.repository.EmployeeRepository;
import com.hrms.service.EmployeeService;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
public class EmployeeServiceImpl implements EmployeeService {

    private final EmployeeRepository employeeRepository;
    private final DepartmentRepository departmentRepository;

    public EmployeeServiceImpl(EmployeeRepository employeeRepository,
                               DepartmentRepository departmentRepository) {
        this.employeeRepository = employeeRepository;
        this.departmentRepository = departmentRepository;
    }

    @Override
    public ResponseDTO<?> getAllEmployees() {
        List<Employee> employees = employeeRepository.findByStatus(1);
        return ResponseDTO.success("success", employees);
    }

    @Override
    public ResponseDTO<?> getEmployeeById(Integer id) {
        Optional<Employee> employeeOpt = employeeRepository.findById(id);
        if (employeeOpt.isEmpty()) {
            return ResponseDTO.error(404, "employee not found");
        }
        return ResponseDTO.success("success", employeeOpt.get());
    }

    @Override
    public ResponseDTO<?> searchEmployees(String name, Integer departmentId, Integer positionId) {
        List<Employee> employees = employeeRepository.searchEmployees(name, departmentId);
        return ResponseDTO.success("success", employees);
    }

    @Override
    @SuppressWarnings("unchecked")
    public ResponseDTO<?> createEmployee(Object employeeDTO) {
        Map<String, Object> map = (Map<String, Object>) employeeDTO;
        
        String empNo = (String) map.get("empNo");
        String name = (String) map.get("name");
        String idCard = (String) map.get("idCard");
        
        if (employeeRepository.existsByEmpNo(empNo)) {
            return ResponseDTO.error(400, "empNo already exists");
        }
        
        if (employeeRepository.existsByIdCard(idCard)) {
            return ResponseDTO.error(400, "idCard already exists");
        }

        Employee employee = new Employee();
        employee.setEmpNo(empNo);
        employee.setName(name);
        employee.setIdCard(idCard);
        
        if (map.containsKey("gender")) {
            employee.setGender(((Number) map.get("gender")).intValue());
        }
        if (map.containsKey("age")) {
            employee.setAge(((Number) map.get("age")).intValue());
        }
        if (map.containsKey("birthDate")) {
            employee.setBirthDate(LocalDate.parse((String) map.get("birthDate")));
        }
        if (map.containsKey("phone")) {
            employee.setPhone((String) map.get("phone"));
        }
        if (map.containsKey("address")) {
            employee.setAddress((String) map.get("address"));
        }
        if (map.containsKey("deptId")) {
            employee.setDeptId(((Number) map.get("deptId")).intValue());
        }
        if (map.containsKey("position")) {
            employee.setPosition((String) map.get("position"));
        }
        if (map.containsKey("team")) {
            employee.setTeam((String) map.get("team"));
        }
        if (map.containsKey("entryDate")) {
            employee.setEntryDate(LocalDate.parse((String) map.get("entryDate")));
        }
        if (map.containsKey("workDate")) {
            employee.setWorkDate(LocalDate.parse((String) map.get("workDate")));
        }
        if (map.containsKey("empType")) {
            employee.setEmpType((String) map.get("empType"));
        }
        if (map.containsKey("contractStart")) {
            employee.setContractStart(LocalDate.parse((String) map.get("contractStart")));
        }
        if (map.containsKey("contractEnd")) {
            employee.setContractEnd(LocalDate.parse((String) map.get("contractEnd")));
        }
        if (map.containsKey("education")) {
            employee.setEducation((String) map.get("education"));
        }
        if (map.containsKey("major")) {
            employee.setMajor((String) map.get("major"));
        }
        if (map.containsKey("school")) {
            employee.setSchool((String) map.get("school"));
        }
        if (map.containsKey("title")) {
            employee.setTitle((String) map.get("title"));
        }
        if (map.containsKey("nation")) {
            employee.setNation((String) map.get("nation"));
        }
        if (map.containsKey("politicalStatus")) {
            employee.setPoliticalStatus((String) map.get("politicalStatus"));
        }
        if (map.containsKey("maritalStatus")) {
            employee.setMaritalStatus(((Number) map.get("maritalStatus")).intValue());
        }
        if (map.containsKey("baseSalary")) {
            employee.setBaseSalary(((Number) map.get("baseSalary")).doubleValue());
        }
        
        employeeRepository.save(employee);
        return ResponseDTO.success("create success", employee);
    }

    @Override
    @SuppressWarnings("unchecked")
    public ResponseDTO<?> updateEmployee(Integer id, Object employeeDTO) {
        Optional<Employee> employeeOpt = employeeRepository.findById(id);
        if (employeeOpt.isEmpty()) {
            return ResponseDTO.error(404, "employee not found");
        }

        Employee employee = employeeOpt.get();
        Map<String, Object> map = (Map<String, Object>) employeeDTO;
        
        if (map.containsKey("name")) {
            employee.setName((String) map.get("name"));
        }
        if (map.containsKey("gender")) {
            employee.setGender(((Number) map.get("gender")).intValue());
        }
        if (map.containsKey("age")) {
            employee.setAge(((Number) map.get("age")).intValue());
        }
        if (map.containsKey("birthDate")) {
            employee.setBirthDate(LocalDate.parse((String) map.get("birthDate")));
        }
        if (map.containsKey("phone")) {
            employee.setPhone((String) map.get("phone"));
        }
        if (map.containsKey("address")) {
            employee.setAddress((String) map.get("address"));
        }
        if (map.containsKey("deptId")) {
            employee.setDeptId(((Number) map.get("deptId")).intValue());
        }
        if (map.containsKey("position")) {
            employee.setPosition((String) map.get("position"));
        }
        if (map.containsKey("team")) {
            employee.setTeam((String) map.get("team"));
        }
        if (map.containsKey("entryDate")) {
            employee.setEntryDate(LocalDate.parse((String) map.get("entryDate")));
        }
        if (map.containsKey("workDate")) {
            employee.setWorkDate(LocalDate.parse((String) map.get("workDate")));
        }
        if (map.containsKey("empType")) {
            employee.setEmpType((String) map.get("empType"));
        }
        if (map.containsKey("contractStart")) {
            employee.setContractStart(LocalDate.parse((String) map.get("contractStart")));
        }
        if (map.containsKey("contractEnd")) {
            employee.setContractEnd(LocalDate.parse((String) map.get("contractEnd")));
        }
        if (map.containsKey("education")) {
            employee.setEducation((String) map.get("education"));
        }
        if (map.containsKey("major")) {
            employee.setMajor((String) map.get("major"));
        }
        if (map.containsKey("school")) {
            employee.setSchool((String) map.get("school"));
        }
        if (map.containsKey("title")) {
            employee.setTitle((String) map.get("title"));
        }
        if (map.containsKey("nation")) {
            employee.setNation((String) map.get("nation"));
        }
        if (map.containsKey("politicalStatus")) {
            employee.setPoliticalStatus((String) map.get("politicalStatus"));
        }
        if (map.containsKey("maritalStatus")) {
            employee.setMaritalStatus(((Number) map.get("maritalStatus")).intValue());
        }
        if (map.containsKey("baseSalary")) {
            employee.setBaseSalary(((Number) map.get("baseSalary")).doubleValue());
        }
        if (map.containsKey("status")) {
            employee.setStatus(((Number) map.get("status")).intValue());
        }
        
        employee.setUpdateTime(LocalDateTime.now());
        employeeRepository.save(employee);
        return ResponseDTO.success("update success", employee);
    }

    @Override
    public ResponseDTO<?> deleteEmployee(Integer id) {
        Optional<Employee> employeeOpt = employeeRepository.findById(id);
        if (employeeOpt.isEmpty()) {
            return ResponseDTO.error(404, "employee not found");
        }
        
        Employee employee = employeeOpt.get();
        employee.setStatus(0);
        employee.setUpdateTime(LocalDateTime.now());
        employeeRepository.save(employee);
        
        return ResponseDTO.success("delete success");
    }

    @Override
    public ResponseDTO<?> getAllDepartments() {
        List<Department> departments = departmentRepository.findByStatus(1);
        return ResponseDTO.success("success", departments);
    }

    @Override
    public ResponseDTO<?> getAllPositions() {
        return ResponseDTO.success("success", List.of());
    }
}