package com.rajesh.livetraffic.model;

import java.util.List;

public class RouteData {
    private String from;
    private String to;
    private double distanceKm;
    private int estimatedMinutes;
    private int delayMinutes;
    private String status;
    private List<String> alternateRoutes;
    private String timestamp;

    public RouteData(String from, String to, double distanceKm, int estimatedMinutes,
                     int delayMinutes, String status, List<String> alternateRoutes) {
        this.from = from;
        this.to = to;
        this.distanceKm = distanceKm;
        this.estimatedMinutes = estimatedMinutes;
        this.delayMinutes = delayMinutes;
        this.status = status;
        this.alternateRoutes = alternateRoutes;
        this.timestamp = java.time.Instant.now().toString();
    }

    public String getFrom() { return from; }
    public void setFrom(String from) { this.from = from; }
    public String getTo() { return to; }
    public void setTo(String to) { this.to = to; }
    public double getDistanceKm() { return distanceKm; }
    public void setDistanceKm(double distanceKm) { this.distanceKm = distanceKm; }
    public int getEstimatedMinutes() { return estimatedMinutes; }
    public void setEstimatedMinutes(int estimatedMinutes) { this.estimatedMinutes = estimatedMinutes; }
    public int getDelayMinutes() { return delayMinutes; }
    public void setDelayMinutes(int delayMinutes) { this.delayMinutes = delayMinutes; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public List<String> getAlternateRoutes() { return alternateRoutes; }
    public void setAlternateRoutes(List<String> alternateRoutes) { this.alternateRoutes = alternateRoutes; }
    public String getTimestamp() { return timestamp; }
    public void setTimestamp(String timestamp) { this.timestamp = timestamp; }
}
