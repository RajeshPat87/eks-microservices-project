package com.rajesh.weather.model;

public class ForecastData {
    private String date;
    private String city;
    private double highTemp;
    private double lowTemp;
    private String condition;
    private String precipitation;

    public ForecastData(String date, String city, double highTemp, double lowTemp,
                        String condition, String precipitation) {
        this.date = date;
        this.city = city;
        this.highTemp = highTemp;
        this.lowTemp = lowTemp;
        this.condition = condition;
        this.precipitation = precipitation;
    }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public double getHighTemp() { return highTemp; }
    public void setHighTemp(double highTemp) { this.highTemp = highTemp; }
    public double getLowTemp() { return lowTemp; }
    public void setLowTemp(double lowTemp) { this.lowTemp = lowTemp; }
    public String getCondition() { return condition; }
    public void setCondition(String condition) { this.condition = condition; }
    public String getPrecipitation() { return precipitation; }
    public void setPrecipitation(String precipitation) { this.precipitation = precipitation; }
}
