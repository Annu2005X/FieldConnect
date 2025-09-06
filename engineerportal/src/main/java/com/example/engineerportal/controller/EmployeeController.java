package com.example.engineerportal.controller;

import com.example.engineerportal.model.Employee;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/employee")
public class EmployeeController {

    @GetMapping
    public Employee getEmployeeInfo() {
        return new Employee("John Doe", "12345", "Field Technician", "+1 123-456-7890", "johndoe@example.com");
    }
}
