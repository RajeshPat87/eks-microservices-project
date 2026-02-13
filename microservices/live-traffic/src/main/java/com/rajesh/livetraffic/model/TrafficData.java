package com.rajesh.livetraffic.model;

public class TrafficData {
    private String location;
    private String status;
    private int congestionLevel;
    private double averageSpeed;
    private int activeIncidents;
    private String latestIncident;
    private String speedUnit;
    private String timestamp;

    public TrafficData(String location, String status, int congestionLevel, double averageSpeed,
                       int activeIncidents, String latestIncident, String speedUnit) {
        this.location = location;
        this.status = status;
        this.congestionLevel = congestionLevel;
        this.averageSpeed = averageSpeed;
        this.activeIncidents = activeIncidents;
        this.latestIncident = latestIncident;
        this.speedUnit = speedUnit;
        this.timestamp = java.time.Instant.now().toString();
    }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public int getCongestionLevel() { return congestionLevel; }
    public void setCongestionLevel(int congestionLevel) { this.congestionLevel = congestionLevel; }
    public double getAverageSpeed() { return averageSpeed; }
    public void setAverageSpeed(double averageSpeed) { this.averageSpeed = averageSpeed; }
    public int getActiveIncidents() { return activeIncidents; }
    public void setActiveIncidents(int activeIncidents) { this.activeIncidents = activeIncidents; }
    public String getLatestIncident() { return latestIncident; }
    public void setLatestIncident(String latestIncident) { this.latestIncident = latestIncident; }
    public String getSpeedUnit() { return speedUnit; }
    public void setSpeedUnit(String speedUnit) { this.speedUnit = speedUnit; }
    public String getTimestamp() { return timestamp; }
    public void setTimestamp(String timestamp) { this.timestamp = timestamp; }
}
