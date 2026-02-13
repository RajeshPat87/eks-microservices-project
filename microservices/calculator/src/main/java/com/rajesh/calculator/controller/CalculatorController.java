package com.rajesh.calculator.controller;

import com.rajesh.calculator.model.CalculationResult;
import com.rajesh.calculator.service.CalculatorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*")
public class CalculatorController {

    @Autowired
    private CalculatorService calculatorService;

    @GetMapping("/calculate")
    public ResponseEntity<CalculationResult> calculate(
            @RequestParam double num1,
            @RequestParam double num2,
            @RequestParam String operation) {
        return ResponseEntity.ok(calculatorService.calculate(num1, num2, operation));
    }

    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> health() {
        return ResponseEntity.ok(Map.of(
                "status", "UP",
                "service", "calculator",
                "platform", "AWS EKS"
        ));
    }
}
