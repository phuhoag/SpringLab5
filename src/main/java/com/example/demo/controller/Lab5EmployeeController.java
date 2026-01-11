package com.example.demo.controller;


import com.example.demo.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

import java.util.LinkedHashMap;
import java.util.Map;

@Controller
public class Lab5EmployeeController {

    @GetMapping("/lab5/add")
    public String showForm(Model model) {

        model.addAttribute("employee", new Employee());

        // Map phòng ban
        Map<String, String> departments = new LinkedHashMap<>();
        departments.put("IT", "CNTT");
        departments.put("HR", "Nhân sự");
        departments.put("BUSINESS", "Kinh doanh");

        model.addAttribute("departments", departments);

        return "add-employee";
    }

    @PostMapping("/lab5/result")
    public String processForm(@ModelAttribute("employee") Employee employee) {
        return "result";
    }
}