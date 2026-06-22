package com.hrms.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "employee")
public class Employee {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "emp_id")
    private Integer empId;
    
    @Column(name = "emp_no", unique = true, nullable = false, length = 50)
    private String empNo;
    
    @Column(name = "name", nullable = false, length = 50)
    private String name;
    
    @Column(name = "age")
    private Integer age;
    
    @Column(name = "gender")
    private Integer gender;
    
    @Column(name = "birth_date")
    private LocalDate birthDate;
    
    @Column(name = "nation", length = 50)
    private String nation;
    
    @Column(name = "political_status", length = 50)
    private String politicalStatus;
    
    @Column(name = "marital_status")
    private Integer maritalStatus;
    
    @Column(name = "title", length = 50)
    private String title;
    
    @Column(name = "major", length = 100)
    private String major;
    
    @Column(name = "education", length = 50)
    private String education;
    
    @Column(name = "school", length = 100)
    private String school;
    
    @Column(name = "graduation_date")
    private LocalDate graduationDate;
    
    @Column(name = "base_salary")
    private Double baseSalary;
    
    @Column(name = "id_card", unique = true, nullable = false, length = 18)
    private String idCard;
    
    @Column(name = "dept_id")
    private Integer deptId;
    
    @Column(name = "position", length = 100)
    private String position;
    
    @Column(name = "team", length = 50)
    private String team;
    
    @Column(name = "entry_date")
    private LocalDate entryDate;
    
    @Column(name = "work_date")
    private LocalDate workDate;
    
    @Column(name = "emp_type", length = 20)
    private String empType;
    
    @Column(name = "contract_start")
    private LocalDate contractStart;
    
    @Column(name = "contract_end")
    private LocalDate contractEnd;
    
    @Column(name = "address", length = 200)
    private String address;
    
    @Column(name = "phone", length = 20)
    private String phone;
    
    @Column(name = "photo", length = 255)
    private String photo;
    
    @Column(name = "status")
    private Integer status;
    
    @Column(name = "other_info", columnDefinition = "TEXT")
    private String otherInfo;
    
    @Column(name = "create_time")
    private LocalDateTime createTime;
    
    @Column(name = "update_time")
    private LocalDateTime updateTime;
    
    @PrePersist
    protected void onCreate() {
        createTime = LocalDateTime.now();
        updateTime = LocalDateTime.now();
        if (status == null) {
            status = 1;
        }
        if (gender == null) {
            gender = 1;
        }
        if (maritalStatus == null) {
            maritalStatus = 0;
        }
        if (empType == null) {
            empType = "工人";
        }
    }
    
    @PreUpdate
    protected void onUpdate() {
        updateTime = LocalDateTime.now();
    }
}