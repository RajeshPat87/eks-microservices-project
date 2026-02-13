package com.rajesh.calculator.model;

public class CalculationResult {
    private double num1;
    private double num2;
    private String operation;
    private double result;
    private String message;
    private String timestamp;

    public CalculationResult(double num1, double num2, String operation, double result, String message) {
        this.num1 = num1;
        this.num2 = num2;
        this.operation = operation;
        this.result = result;
        this.message = message;
        this.timestamp = java.time.Instant.now().toString();
    }

    // Getters and Setters
    public double getNum1() { return num1; }
    public void setNum1(double num1) { this.num1 = num1; }
    public double getNum2() { return num2; }
    public void setNum2(double num2) { this.num2 = num2; }
    public String getOperation() { return operation; }
    public void setOperation(String operation) { this.operation = operation; }
    public double getResult() { return result; }
    public void setResult(double result) { this.result = result; }
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    public String getTimestamp() { return timestamp; }
    public void setTimestamp(String timestamp) { this.timestamp = timestamp; }
}
