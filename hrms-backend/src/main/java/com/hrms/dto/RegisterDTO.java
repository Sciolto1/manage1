package com.hrms.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class RegisterDTO {
    
    @NotBlank(message = "username cannot be empty")
    @Size(min = 3, max = 50, message = "username length must be between 3-50")
    private String username;
    
    @NotBlank(message = "password cannot be empty")
    @Size(min = 6, max = 100, message = "password length must be between 6-100")
    private String password;
    
    @NotBlank(message = "realName cannot be empty")
    @Size(max = 50, message = "realName length cannot exceed 50")
    private String realName;
    
    @Size(max = 20, message = "phone length cannot exceed 20")
    private String phone;
    
    @Email(message = "email format is incorrect")
    @Size(max = 100, message = "email length cannot exceed 100")
    private String email;
}