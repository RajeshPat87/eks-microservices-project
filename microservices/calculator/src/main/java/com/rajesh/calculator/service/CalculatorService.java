package com.rajesh.calculator.service;

import com.rajesh.calculator.model.CalculationResult;
import org.springframework.stereotype.Service;

@Service
public class CalculatorService {

    public CalculationResult calculate(double num1, double num2, String operation) {
        double result;
        switch (operation.toLowerCase()) {
            case "add":
                result = num1 + num2;
                break;
            case "subtract":
                result = num1 - num2;
                break;
            case "multiply":
                result = num1 * num2;
                break;
            case "divide":
                if (num2 == 0) {
                    return new CalculationResult(num1, num2, operation, 0, "Error: Division by zero");
                }
                result = num1 / num2;
                break;
            case "modulus":
                if (num2 == 0) {
                    return new CalculationResult(num1, num2, operation, 0, "Error: Division by zero");
                }
                result = num1 % num2;
                break;
            case "power":
                result = Math.pow(num1, num2);
                break;
            default:
                return new CalculationResult(num1, num2, operation, 0,
                        "Error: Unknown operation. Use: add, subtract, multiply, divide, modulus, power");
        }
        return new CalculationResult(num1, num2, operation, result, "Success");
    }
}
