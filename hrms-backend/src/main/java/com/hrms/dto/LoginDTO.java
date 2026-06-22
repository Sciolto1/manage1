package com.hrms.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class LoginDTO {
    
    @NotBlank(message = "username cannot be empty")
    private String username;
    
    @NotBlank(message = "password cannot be empty")
    private String password;
}