package com.example.engineerportal.controller;

import com.example.engineerportal.model.LoginRequest;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/login")
public class LoginController {

    @PostMapping
    public String login(@RequestBody LoginRequest loginRequest) {
        if ("12345".equals(loginRequest.getId()) && "password".equals(loginRequest.getPassword())) {
            return "Login successful";
        } else {
            throw new RuntimeException("Invalid credentials");
        }
    }
}
