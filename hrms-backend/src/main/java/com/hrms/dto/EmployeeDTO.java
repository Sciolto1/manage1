package com.hrms.dto;

import lombok.Data;
import java.time.LocalDate;

@Data
public class EmployeeDTO {

    private Integer employeeId;
    private String employeeNo;
    private String name;
    private String gender;
    private LocalDate birthDate;
    private String idCard;
    private String phone;
    private String email;
    private String address;
    private Integer departmentId;
    private String departmentName;
    private Integer positionId;
    private String positionName;
    private String education;
    private String major;
    private String skills;
    private LocalDate hireDate;
    private LocalDate probationEndDate;
    private String employmentType;
    private String workStatus;
    private String remark;
}