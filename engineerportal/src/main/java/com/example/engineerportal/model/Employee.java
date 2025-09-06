package com.example.engineerportal.model;

public class Employee {
    private String name;
    private String id;
    private String role;
    private String phone;
    private String email;

    // Constructor
    public Employee(String name, String id, String role, String phone, String email) {
        this.name = name;
        this.id = id;
        this.role = role;
        this.phone = phone;
        this.email = email;
    }

    // Getters and Setters
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
}
