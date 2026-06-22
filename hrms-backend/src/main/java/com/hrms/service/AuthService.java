package com.hrms.service;

import com.hrms.dto.LoginDTO;
import com.hrms.dto.RegisterDTO;
import com.hrms.dto.ResponseDTO;

public interface AuthService {
    ResponseDTO<?> login(LoginDTO loginDTO);
    ResponseDTO<?> register(RegisterDTO registerDTO);
}