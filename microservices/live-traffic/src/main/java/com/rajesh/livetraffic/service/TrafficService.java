package com.rajesh.livetraffic.service;

import com.rajesh.livetraffic.model.TrafficData;
import com.rajesh.livetraffic.model.RouteData;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class TrafficService {

    private final String[] statuses = {"Light", "Moderate", "Heavy", "Gridlock"};
    private final String[] incidents = {
            "None", "Minor accident on main road", "Road construction ahead",
            "Traffic signal malfunction", "Vehicle breakdown blocking lane",
            "Weather-related slowdown"
    };

    public TrafficData getTrafficStatus(String location) {
        Random rand = new Random();
        int congestionLevel = rand.nextInt(100);
        String status;
        if (congestionLevel < 25) status = "Light";
        else if (congestionLevel < 50) status = "Moderate";
        else if (congestionLevel < 80) status = "Heavy";
        else status = "Gridlock";

        int activeIncidents = rand.nextInt(5);
        double avgSpeed = 60 - (congestionLevel * 0.5);

        return new TrafficData(
                location,
                status,
                congestionLevel,
                Math.max(5, Math.round(avgSpeed * 10.0) / 10.0),
                activeIncidents,
                incidents[rand.nextInt(incidents.length)],
                "km/h"
        );
    }

    public RouteData getRouteInfo(String from, String to) {
        Random rand = new Random();
        double distance = 10 + rand.nextDouble() * 90;
        int baseMinutes = (int) (distance * 1.2);
        int delayMinutes = rand.nextInt(30);
        String status = delayMinutes < 5 ? "Clear" : delayMinutes < 15 ? "Minor Delays" : "Major Delays";

        List<String> alternateRoutes = List.of(
                "Via Highway - " + (baseMinutes - 5 + rand.nextInt(10)) + " min",
                "Via Local Roads - " + (baseMinutes + 10 + rand.nextInt(15)) + " min"
        );

        return new RouteData(
                from,
                to,
                Math.round(distance * 10.0) / 10.0,
                baseMinutes + delayMinutes,
                delayMinutes,
                status,
                alternateRoutes
        );
    }
}
