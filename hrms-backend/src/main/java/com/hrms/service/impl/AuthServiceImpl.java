package com.hrms.service.impl;

import com.hrms.dto.LoginDTO;
import com.hrms.dto.RegisterDTO;
import com.hrms.dto.ResponseDTO;
import com.hrms.entity.User;
import com.hrms.repository.UserRepository;
import com.hrms.service.AuthService;
import com.hrms.util.JwtUtil;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Service
public class AuthServiceImpl implements AuthService {

    private final UserRepository userRepository;
    private final JwtUtil jwtUtil;

    public AuthServiceImpl(UserRepository userRepository, JwtUtil jwtUtil) {
        this.userRepository = userRepository;
        this.jwtUtil = jwtUtil;
    }

    @Override
    public ResponseDTO<?> login(LoginDTO loginDTO) {
        Optional<User> userOpt = userRepository.findByUsername(loginDTO.getUsername());

        if (userOpt.isEmpty()) {
            return ResponseDTO.error(401, "username or password error");
        }

        User user = userOpt.get();

        if (!loginDTO.getPassword().equals(user.getPassword())) {
            return ResponseDTO.error(401, "username or password error");
        }

        if (user.getStatus() != 1) {
            return ResponseDTO.error(401, "user is disabled");
        }

        String token = jwtUtil.generateToken(user.getUsername(), user.getUserId(), user.getRoleId());

        Map<String, Object> result = new HashMap<>();
        result.put("token", token);
        result.put("userId", user.getUserId());
        result.put("username", user.getUsername());
        result.put("realName", user.getRealName());
        result.put("roleId", user.getRoleId());

        return ResponseDTO.success("login success", result);
    }

    @Override
    public ResponseDTO<?> register(RegisterDTO registerDTO) {
        if (userRepository.existsByUsername(registerDTO.getUsername())) {
            return ResponseDTO.error(400, "username already exists");
        }

        User user = new User();
        user.setUsername(registerDTO.getUsername());
        user.setPassword(registerDTO.getPassword());
        user.setRealName(registerDTO.getRealName());
        user.setPhone(registerDTO.getPhone());
        user.setEmail(registerDTO.getEmail());
        user.setRoleId(5);
        user.setStatus(1);

        userRepository.save(user);

        return ResponseDTO.success("register success");
    }
}