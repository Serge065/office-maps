import { useTheme } from '../context/ThemeContext';
import UamocLogo from '../assets/uamoc.svg?react';
import './TopBar.css';

export default function TopBar({ title, children, actions }) {
  const { theme, toggleTheme } = useTheme();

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
        <button className="md-icon-btn" onClick={toggleTheme} title="Сменить тему">
          <span className="md-icon">{theme === 'dark' ? 'light_mode' : 'dark_mode'}</span>
        </button>
      </div>
    </header>
  );
}