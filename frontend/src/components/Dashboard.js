import React, { useState } from 'react';
import { getCalculation, getWeather, getWeatherForecast, getTraffic, getRoute } from '../services/api';

const Dashboard = ({ user, onLogout }) => {
  const [activeTab, setActiveTab] = useState('calculator');
  const [result, setResult] = useState(null);
  const [loading, setLoading] = useState(false);

  // Calculator state
  const [num1, setNum1] = useState('');
  const [num2, setNum2] = useState('');
  const [operation, setOperation] = useState('add');

  // Weather state
  const [city, setCity] = useState('');

  // Traffic state
  const [location, setLocation] = useState('');
  const [routeFrom, setRouteFrom] = useState('');
  const [routeTo, setRouteTo] = useState('');

  const handleCalculate = async () => {
    setLoading(true);
    try {
      const data = await getCalculation(num1, num2, operation);
      setResult(data);
    } catch (err) { setResult({ error: err.message }); }
    setLoading(false);
  };

  const handleWeather = async () => {
    setLoading(true);
    try {
      const data = await getWeather(city);
      setResult(data);
    } catch (err) { setResult({ error: err.message }); }
    setLoading(false);
  };

  const handleForecast = async () => {
    setLoading(true);
    try {
      const data = await getWeatherForecast(city);
      setResult(data);
    } catch (err) { setResult({ error: err.message }); }
    setLoading(false);
  };

  const handleTraffic = async () => {
    setLoading(true);
    try {
      const data = await getTraffic(location);
      setResult(data);
    } catch (err) { setResult({ error: err.message }); }
    setLoading(false);
  };

  const handleRoute = async () => {
    setLoading(true);
    try {
      const data = await getRoute(routeFrom, routeTo);
      setResult(data);
    } catch (err) { setResult({ error: err.message }); }
    setLoading(false);
  };

  const styles = {
    header: { backgroundColor: '#1a1a2e', color: 'white', padding: '16px 32px', display: 'flex', justifyContent: 'space-between', alignItems: 'center' },
    nav: { display: 'flex', gap: '8px', padding: '16px 32px', backgroundColor: '#16213e' },
    navBtn: (active) => ({ padding: '10px 24px', border: 'none', borderRadius: '8px', cursor: 'pointer', fontWeight: 'bold', backgroundColor: active ? '#e94560' : '#0f3460', color: 'white', fontSize: '14px' }),
    content: { padding: '32px', maxWidth: '900px', margin: '0 auto' },
    card: { backgroundColor: 'white', borderRadius: '12px', padding: '24px', boxShadow: '0 2px 8px rgba(0,0,0,0.1)', marginBottom: '20px' },
    input: { padding: '10px', borderRadius: '6px', border: '1px solid #ddd', fontSize: '14px', width: '200px' },
    select: { padding: '10px', borderRadius: '6px', border: '1px solid #ddd', fontSize: '14px' },
    btn: { padding: '10px 24px', backgroundColor: '#e94560', color: 'white', border: 'none', borderRadius: '6px', cursor: 'pointer', fontWeight: 'bold' },
    logoutBtn: { padding: '8px 16px', backgroundColor: 'transparent', color: '#e94560', border: '1px solid #e94560', borderRadius: '6px', cursor: 'pointer' },
    result: { backgroundColor: '#f8f9fa', borderRadius: '8px', padding: '16px', marginTop: '16px', fontFamily: 'monospace', whiteSpace: 'pre-wrap', fontSize: '13px' }
  };

  return (
    <div>
      <div style={styles.header}>
        <div>
          <h2 style={{ margin: 0 }}>EKS Microservices Dashboard</h2>
          <small style={{ color: '#a0a0b0' }}>AWS EKS Platform • Logged in as {user}</small>
        </div>
        <button style={styles.logoutBtn} onClick={onLogout}>Logout</button>
      </div>

      <div style={styles.nav}>
        {['calculator', 'weather', 'traffic'].map(tab => (
          <button key={tab} style={styles.navBtn(activeTab === tab)} onClick={() => { setActiveTab(tab); setResult(null); }}>
            {tab === 'calculator' ? '🧮 Calculator' : tab === 'weather' ? '🌤 Weather' : '🚦 Traffic'}
          </button>
        ))}
      </div>

      <div style={styles.content}>
        {activeTab === 'calculator' && (
          <div style={styles.card}>
            <h3>Calculator Service</h3>
            <div style={{ display: 'flex', gap: '12px', flexWrap: 'wrap', alignItems: 'center' }}>
              <input style={styles.input} type="number" placeholder="Number 1" value={num1} onChange={e => setNum1(e.target.value)} />
              <select style={styles.select} value={operation} onChange={e => setOperation(e.target.value)}>
                <option value="add">Add (+)</option>
                <option value="subtract">Subtract (-)</option>
                <option value="multiply">Multiply (×)</option>
                <option value="divide">Divide (÷)</option>
                <option value="power">Power (^)</option>
                <option value="modulus">Modulus (%)</option>
              </select>
              <input style={styles.input} type="number" placeholder="Number 2" value={num2} onChange={e => setNum2(e.target.value)} />
              <button style={styles.btn} onClick={handleCalculate} disabled={loading}>
                {loading ? 'Calculating...' : 'Calculate'}
              </button>
            </div>
          </div>
        )}

        {activeTab === 'weather' && (
          <div style={styles.card}>
            <h3>Weather Service</h3>
            <div style={{ display: 'flex', gap: '12px', flexWrap: 'wrap', alignItems: 'center' }}>
              <input style={styles.input} type="text" placeholder="Enter city name" value={city} onChange={e => setCity(e.target.value)} />
              <button style={styles.btn} onClick={handleWeather} disabled={loading}>Current Weather</button>
              <button style={{ ...styles.btn, backgroundColor: '#0f3460' }} onClick={handleForecast} disabled={loading}>5-Day Forecast</button>
            </div>
          </div>
        )}

        {activeTab === 'traffic' && (
          <div style={styles.card}>
            <h3>Live Traffic Service</h3>
            <div style={{ display: 'flex', gap: '12px', flexWrap: 'wrap', alignItems: 'center', marginBottom: '16px' }}>
              <input style={styles.input} type="text" placeholder="Enter location" value={location} onChange={e => setLocation(e.target.value)} />
              <button style={styles.btn} onClick={handleTraffic} disabled={loading}>Get Traffic</button>
            </div>
            <h4>Route Planner</h4>
            <div style={{ display: 'flex', gap: '12px', flexWrap: 'wrap', alignItems: 'center' }}>
              <input style={styles.input} type="text" placeholder="From" value={routeFrom} onChange={e => setRouteFrom(e.target.value)} />
              <input style={styles.input} type="text" placeholder="To" value={routeTo} onChange={e => setRouteTo(e.target.value)} />
              <button style={styles.btn} onClick={handleRoute} disabled={loading}>Get Route</button>
            </div>
          </div>
        )}

        {result && (
          <div style={styles.card}>
            <h4>Response</h4>
            <div style={styles.result}>{JSON.stringify(result, null, 2)}</div>
          </div>
        )}
      </div>
    </div>
  );
};

export default Dashboard;
