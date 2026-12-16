import { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { userApi } from '../api/client';
import TopBar from '../components/TopBar';
import './UsersPage.css';

const ROLE_LABELS = {
  admin: 'Администратор',
  mod: 'Модератор',
  user: 'Пользователь',
};

const ROLES = ['user', 'mod', 'admin'];

function UserEditModal({ target, currentUserId, onSave, onClose }) {
  const isSelf = target.id === currentUserId;
  const [role, setRole] = useState(target.role);
  const [password, setPassword] = useState('');
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState('');

  const handleSave = async () => {
    setError('');
    if (password && password.length < 6) {
      setError('Пароль должен быть минимум 6 символов');
      return;
    }
    setSaving(true);
    try {
      const body = { role };
      if (password) body.password = password;
      await onSave(body);
      onClose();
    } catch (e) {
      setError(e.message || 'Не удалось сохранить');
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal" style={{ width: 420 }} onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">Редактировать пользователя</span>
          <button className="md-icon-btn" onClick={onClose}>
            <span className="md-icon">close</span>
          </button>
        </div>

        {error && (
          <div style={{
            color: 'var(--md-sys-color-error)',
            fontSize: 13,
            marginBottom: 12,
            padding: '8px 12px',
            background: 'color-mix(in srgb, var(--md-sys-color-error) 10%, transparent)',
            borderRadius: 8,
          }}>
            {error}
          </div>
        )}

        <div className="form-group">
          <label className="form-label">Логин</label>
          <input className="form-input" value={target.username} disabled />
        </div>

        <div className="form-group">
          <label className="form-label">Роль</label>
          <select
            className="form-input"
            value={role}
            disabled={isSelf}
            onChange={e => setRole(e.target.value)}
          >
            {ROLES.map(r => (
              <option key={r} value={r}>{ROLE_LABELS[r]}</option>
            ))}
          </select>
          {isSelf && (
            <p style={{ marginTop: 6, fontSize: 12, color: 'var(--md-sys-color-on-surface-variant)' }}>
              Свою роль изменить нельзя
            </p>
          )}
        </div>

        <div className="form-group">
          <label className="form-label">Новый пароль</label>
          <input
            className="form-input"
            type="password"
            value={password}
            onChange={e => setPassword(e.target.value)}
            placeholder="Оставьте пустым, чтобы не менять"
            autoComplete="new-password"
          />
        </div>

        <div className="modal-actions">
          <div style={{ flex: 1 }} />
          <button className="btn btn-secondary" onClick={onClose} disabled={saving}>Отмена</button>
          <button className="btn btn-primary" onClick={handleSave} disabled={saving}>
            {saving ? 'Сохранение...' : 'Сохранить'}
          </button>
        </div>
      </div>
    </div>
  );
}

export default function UsersPage() {
  const { user, loading: authLoading } = useAuth();
  const navigate = useNavigate();

  const [users, setUsers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [form, setForm] = useState({ username: '', password: '', role: 'user' });
  const [creating, setCreating] = useState(false);
  const [editing, setEditing] = useState(null);
  const [deleteConfirmId, setDeleteConfirmId] = useState(null);
  const [busyId, setBusyId] = useState(null);

  useEffect(() => {
    if (!authLoading && !user) navigate('/login');
  }, [user, authLoading, navigate]);

  useEffect(() => {
    if (!user) return;
    userApi.getAll()
      .then(setUsers)
      .catch(e => setError(e.message || 'Не удалось загрузить пользователей'))
      .finally(() => setLoading(false));
  }, [user]);

  const handleCreate = async (e) => {
    e.preventDefault();
    const username = form.username.trim();
    if (!username || !form.password) return;
    setCreating(true);
    setError('');
    try {
      const created = await userApi.create({
        username,
        password: form.password,
        role: form.role,
      });
      setUsers(us => [...us, created]);
      setForm({ username: '', password: '', role: 'user' });
    } catch (err) {
      setError(err.message || 'Не удалось создать пользователя');
    } finally {
      setCreating(false);
    }
  };

  const handleUpdate = async (body) => {
    const updated = await userApi.update(editing.id, body);
    setUsers(us => us.map(u => (u.id === updated.id ? updated : u)));
  };

  const handleDelete = async (target) => {
    if (deleteConfirmId !== target.id) {
      setDeleteConfirmId(target.id);
      return;
    }
    setBusyId(target.id);
    setError('');
    try {
      await userApi.delete(target.id);
      setUsers(us => us.filter(u => u.id !== target.id));
      setDeleteConfirmId(null);
    } catch (err) {
      setError(err.message || 'Не удалось удалить пользователя');
    } finally {
      setBusyId(null);
    }
  };

  if (authLoading || !user) return null;

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%' }}>
      <TopBar
        title="Пользователи"
        actions={
          <>
            <button
              className="btn btn-ghost"
              style={{ padding: '6px 14px', fontSize: 13 }}
              onClick={() => navigate('/')}
            >
              <span className="md-icon" style={{ fontSize: 16 }}>arrow_back</span>
              К картам
            </button>
            <button
              className="btn btn-ghost"
              style={{ padding: '6px 14px', fontSize: 13 }}
              onClick={() => navigate('/admin')}
            >
              <span className="md-icon" style={{ fontSize: 16 }}>settings</span>
              Данные
            </button>
          </>
        }
      />

      <div className="users-page">
        <div className="users-container">
          <div className="admin-card">
            <div className="admin-card-header">
              <span className="admin-card-title">Управление пользователями</span>
              <span className="admin-card-count">{users.length}</span>
            </div>

            {error && (
              <div className="users-error">
                <span className="md-icon" style={{ fontSize: 16, flexShrink: 0 }}>error</span>
                <span>{error}</span>
                <button className="md-icon-btn" onClick={() => setError('')} style={{ marginLeft: 'auto' }}>
                  <span className="md-icon" style={{ fontSize: 16 }}>close</span>
                </button>
              </div>
            )}

            <form className="admin-add-row users-add-row" onSubmit={handleCreate}>
              <input
                className="form-input"
                value={form.username}
                maxLength={20}
                onChange={e => setForm(f => ({ ...f, username: e.target.value }))}
                placeholder="Логин"
                style={{ flex: 1, minWidth: 120 }}
              />
              <input
                className="form-input"
                type="password"
                value={form.password}
                onChange={e => setForm(f => ({ ...f, password: e.target.value }))}
                placeholder="Пароль (мин. 6)"
                style={{ flex: 1, minWidth: 140 }}
                autoComplete="new-password"
              />
              <select
                className="form-input"
                value={form.role}
                onChange={e => setForm(f => ({ ...f, role: e.target.value }))}
                style={{ width: 160, flexShrink: 0 }}
              >
                {ROLES.map(r => (
                  <option key={r} value={r}>{ROLE_LABELS[r]}</option>
                ))}
              </select>
              <button
                className="btn btn-primary"
                style={{ padding: '8px 16px', fontSize: 13 }}
                disabled={creating || !form.username.trim() || !form.password}
              >
                <span className="md-icon" style={{ fontSize: 16 }}>person_add</span>
                Добавить
              </button>
            </form>

            <div className="admin-list">
              {loading && (
                <div className="admin-empty">
                  <span className="md-icon" style={{ animation: 'spin 1s linear infinite' }}>sync</span>
                  &nbsp;Загрузка...
                </div>
              )}
              {!loading && users.length === 0 && (
                <div className="admin-empty">Нет пользователей</div>
              )}
              {users.map(u => {
                const isSelf = u.id === user.id;
                const isConfirm = deleteConfirmId === u.id;
                const isBusy = busyId === u.id;
                return (
                  <div key={u.id} className={`admin-list-item users-row${isConfirm ? ' users-row-confirm' : ''}`}>
                    <span className="md-icon users-avatar">person</span>
                    <div className="users-row-info">
                      <span className="admin-item-name">
                        {u.username}
                        {isSelf && <span className="users-self-label">это вы</span>}
                      </span>
                      <span className={`users-role users-role-${u.role}`}>
                        {ROLE_LABELS[u.role] || u.role}
                      </span>
                    </div>
                    <button
                      className="md-icon-btn"
                      title="Редактировать"
                      disabled={isBusy}
                      onClick={() => { setEditing(u); setDeleteConfirmId(null); }}
                    >
                      <span className="md-icon" style={{ fontSize: 18 }}>edit</span>
                    </button>
                    <button
                      className="md-icon-btn"
                      title={isSelf
                        ? 'Нельзя удалить собственный аккаунт'
                        : (isConfirm ? 'Нажмите ещё раз для подтверждения' : 'Удалить')}
                      disabled={isSelf || isBusy}
                      onClick={() => handleDelete(u)}
                      style={{ color: isConfirm ? 'var(--md-sys-color-error)' : undefined }}
                    >
                      <span className="md-icon" style={{ fontSize: 18 }}>
                        {isConfirm ? 'delete_forever' : 'delete'}
                      </span>
                    </button>
                    {isConfirm && (
                      <button
                        className="md-icon-btn"
                        title="Отмена"
                        onClick={() => setDeleteConfirmId(null)}
                      >
                        <span className="md-icon" style={{ fontSize: 18 }}>close</span>
                      </button>
                    )}
                  </div>
                );
              })}
            </div>
          </div>
        </div>
      </div>

      {editing && (
        <UserEditModal
          target={editing}
          currentUserId={user.id}
          onSave={handleUpdate}
          onClose={() => setEditing(null)}
        />
      )}
    </div>
  );
}
