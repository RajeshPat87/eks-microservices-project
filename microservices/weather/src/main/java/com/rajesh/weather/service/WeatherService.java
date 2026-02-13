package com.rajesh.weather.service;

import com.rajesh.weather.model.WeatherData;
import com.rajesh.weather.model.ForecastData;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.*;

@Service
public class WeatherService {

    private final Map<String, double[]> cityTemperatures = Map.of(
            "london", new double[]{8, 15, 85},
            "newyork", new double[]{5, 12, 60},
            "tokyo", new double[]{10, 18, 70},
            "mumbai", new double[]{25, 35, 75},
            "sydney", new double[]{18, 28, 55},
            "paris", new double[]{7, 14, 80},
            "dubai", new double[]{22, 38, 30},
            "berlin", new double[]{3, 10, 75},
            "toronto", new double[]{-2, 8, 65},
            "singapore", new double[]{26, 32, 85}
    );

    private final String[] conditions = {"Sunny", "Partly Cloudy", "Cloudy", "Rainy", "Stormy", "Windy", "Foggy"};

    public WeatherData getWeather(String city) {
        String normalizedCity = city.toLowerCase().replaceAll("\\s+", "");
        double[] temps = cityTemperatures.getOrDefault(normalizedCity, new double[]{15, 25, 50});

        Random rand = new Random();
        double temperature = temps[0] + rand.nextDouble() * (temps[1] - temps[0]);
        double humidity = temps[2] + (rand.nextDouble() * 20 - 10);
        double windSpeed = 5 + rand.nextDouble() * 30;
        String condition = conditions[rand.nextInt(conditions.length)];

        return new WeatherData(
                city,
                Math.round(temperature * 10.0) / 10.0,
                Math.round(humidity * 10.0) / 10.0,
                condition,
                Math.round(windSpeed * 10.0) / 10.0,
                "°C",
                "km/h"
        );
    }

    public List<ForecastData> getForecast(String city) {
        List<ForecastData> forecast = new ArrayList<>();
        Random rand = new Random();
        String normalizedCity = city.toLowerCase().replaceAll("\\s+", "");
        double[] temps = cityTemperatures.getOrDefault(normalizedCity, new double[]{15, 25, 50});

        for (int i = 1; i <= 5; i++) {
            LocalDate date = LocalDate.now().plusDays(i);
            double high = temps[1] + (rand.nextDouble() * 6 - 3);
            double low = temps[0] + (rand.nextDouble() * 6 - 3);
            String condition = conditions[rand.nextInt(conditions.length)];

            forecast.add(new ForecastData(
                    date.toString(),
                    city,
                    Math.round(high * 10.0) / 10.0,
                    Math.round(low * 10.0) / 10.0,
                    condition,
                    Math.round(temps[2] + (rand.nextDouble() * 20 - 10)) + "%"
            ));
        }
        return forecast;
    }
}
