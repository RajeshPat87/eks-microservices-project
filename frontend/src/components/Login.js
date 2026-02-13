import React, { useState } from 'react';

const Login = ({ onLogin }) => {
  const [username, setUsername] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');

  const handleSubmit = (e) => {
    e.preventDefault();
    if (username === 'admin' && password === 'admin123') {
      onLogin(username);
    } else {
      setError('Invalid credentials. Use admin / admin123');
    }
  };

  const styles = {
    container: { display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: '100vh', backgroundColor: '#1a1a2e' },
    card: { backgroundColor: '#16213e', padding: '40px', borderRadius: '12px', boxShadow: '0 8px 32px rgba(0,0,0,0.3)', width: '380px' },
    title: { color: '#e94560', textAlign: 'center', marginBottom: '8px', fontSize: '28px', fontWeight: 'bold' },
    subtitle: { color: '#a0a0b0', textAlign: 'center', marginBottom: '30px', fontSize: '14px' },
    input: { width: '100%', padding: '12px', marginBottom: '16px', borderRadius: '8px', border: '1px solid #333', backgroundColor: '#0f3460', color: '#fff', fontSize: '14px', boxSizing: 'border-box' },
    button: { width: '100%', padding: '14px', backgroundColor: '#e94560', color: 'white', border: 'none', borderRadius: '8px', fontSize: '16px', cursor: 'pointer', fontWeight: 'bold' },
    error: { color: '#ff6b6b', textAlign: 'center', marginBottom: '16px', fontSize: '13px' },
    badge: { display: 'inline-block', backgroundColor: '#e94560', color: 'white', padding: '4px 12px', borderRadius: '20px', fontSize: '11px', marginBottom: '20px', textAlign: 'center', width: 'fit-content', margin: '0 auto 20px' }
  };

  return (
    <div style={styles.container}>
      <div style={styles.card}>
        <h1 style={styles.title}>EKS Dashboard</h1>
        <div style={{ textAlign: 'center' }}><span style={styles.badge}>AWS EKS Platform</span></div>
        <p style={styles.subtitle}>Microservices Management Console</p>
        {error && <p style={styles.error}>{error}</p>}
        <form onSubmit={handleSubmit}>
          <input style={styles.input} type="text" placeholder="Username" value={username} onChange={(e) => setUsername(e.target.value)} required />
          <input style={styles.input} type="password" placeholder="Password" value={password} onChange={(e) => setPassword(e.target.value)} required />
          <button style={styles.button} type="submit">Sign In</button>
        </form>
      </div>
    </div>
  );
};

export default Login;
