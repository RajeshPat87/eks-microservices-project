package com.rajesh.livetraffic.controller;

import com.rajesh.livetraffic.model.TrafficData;
import com.rajesh.livetraffic.model.RouteData;
import com.rajesh.livetraffic.service.TrafficService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/traffic")
@CrossOrigin(origins = "*")
public class TrafficController {

    @Autowired
    private TrafficService trafficService;

    @GetMapping
    public ResponseEntity<TrafficData> getTraffic(@RequestParam String location) {
        return ResponseEntity.ok(trafficService.getTrafficStatus(location));
    }

    @GetMapping("/route")
    public ResponseEntity<RouteData> getRoute(@RequestParam String from, @RequestParam String to) {
        return ResponseEntity.ok(trafficService.getRouteInfo(from, to));
    }

    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> health() {
        return ResponseEntity.ok(Map.of(
                "status", "UP",
                "service", "live-traffic",
                "platform", "AWS EKS"
        ));
    }
}
