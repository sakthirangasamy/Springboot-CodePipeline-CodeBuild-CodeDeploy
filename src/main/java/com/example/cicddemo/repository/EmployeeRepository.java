package com.example.cicddemo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.cicddemo.entity.Employee;

public interface EmployeeRepository
        extends JpaRepository<Employee, Long> {
}