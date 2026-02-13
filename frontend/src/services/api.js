import axios from 'axios';

// Service URLs - configured via environment variables or K8s service discovery
const CALCULATOR_URL = process.env.REACT_APP_CALCULATOR_URL || '/api/calculator';
const WEATHER_URL = process.env.REACT_APP_WEATHER_URL || '/api/weather';
const TRAFFIC_URL = process.env.REACT_APP_TRAFFIC_URL || '/api/traffic';

// Calculator Service
export const getCalculation = async (num1, num2, operation) => {
  const response = await axios.get(`${CALCULATOR_URL}/calculate`, {
    params: { num1, num2, operation }
  });
  return response.data;
};

// Weather Service
export const getWeather = async (city) => {
  const response = await axios.get(`${WEATHER_URL}`, {
    params: { city }
  });
  return response.data;
};

export const getWeatherForecast = async (city) => {
  const response = await axios.get(`${WEATHER_URL}/forecast`, {
    params: { city }
  });
  return response.data;
};

// Traffic Service
export const getTraffic = async (location) => {
  const response = await axios.get(`${TRAFFIC_URL}`, {
    params: { location }
  });
  return response.data;
};

export const getRoute = async (from, to) => {
  const response = await axios.get(`${TRAFFIC_URL}/route`, {
    params: { from, to }
  });
  return response.data;
};
