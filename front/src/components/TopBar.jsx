import { useNavigate } from 'react-router-dom';
import { useTheme } from '../context/ThemeContext';
import { useAuth } from '../context/AuthContext';
import UamocLogo from '../assets/uamoc.svg?react';
import './TopBar.css';

export default function TopBar({ title, children, actions }) {
  const { theme, toggleTheme } = useTheme();
  const { logout } = useAuth();
  const navigate = useNavigate();

  const handleLogout = async () => {
    await logout();
    navigate('/login', { replace: true });
  };

  return (
    <header className="topbar">
      <div className="topbar-left">
        <UamocLogo className="md-icon topbar-logo-icon" />
        <span className="topbar-title">{title || 'Карта офиса'}</span>
      </div>
      <div className="topbar-center">
        {children}
      </div>
      <div className="topbar-right">
        {actions}
        <button
          className="btn btn-secondary"
          style={{ padding: '6px 14px', fontSize: 13 }}
          onClick={handleLogout}
          title="Выйти из аккаунта"
        >
          <span className="md-icon" style={{ fontSize: 16 }}>logout</span>
          Выйти
        </button>
        <button className="md-icon-btn" onClick={toggleTheme} title="Сменить тему">
          <span className="md-icon">{theme === 'dark' ? 'light_mode' : 'dark_mode'}</span>
        </button>
      </div>
    </header>
  );
}