import { createContext, useContext, useState, useEffect, useCallback } from 'react';
import { authApi, setAccessToken, setUnauthHandler } from '../api/client';

const AuthContext = createContext(null);

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);
  const [loading, setLoading] = useState(true);

  const logout = useCallback(async () => {
    try { await authApi.logout(); } catch { }
    setAccessToken(null);
    setUser(null);
    sessionStorage.setItem('logged_out', '1');
  }, []);

  useEffect(() => {
    setUnauthHandler(logout);
  }, [logout]);

  useEffect(() => {
    if (sessionStorage.getItem('logged_out')) {
      setLoading(false);
      return;
    }
    authApi.refresh()
      .then(data => {
        setAccessToken(data.access_token);
        setUser(data.user);
      })
      .catch(() => { })
      .finally(() => setLoading(false));
  }, []);

  const login = async (username, password) => {
    const data = await authApi.login({ username, password });

    sessionStorage.removeItem('logged_out');

    setAccessToken(data.access_token);
    setUser(data.user);

    return data.user;
  };

  return (
    <AuthContext.Provider value={{ user, loading, login, logout }}>
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const ctx = useContext(AuthContext);
  if (!ctx) throw new Error('useAuth must be used within AuthProvider');
  return ctx;
}