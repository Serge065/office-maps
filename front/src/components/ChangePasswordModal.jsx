import { useState } from 'react';
import { authApi } from '../api/client';

export default function ChangePasswordModal({ onClose }) {
  const [oldPwd, setOldPwd] = useState('');
  const [newPwd, setNewPwd] = useState('');
  const [confirm, setConfirm] = useState('');
  const [error, setError] = useState('');
  const [saving, setSaving] = useState(false);
  const [success, setSuccess] = useState(false);

  const handleSave = async () => {
    setError('');
    if (newPwd.length < 6) { setError('Новый пароль должен быть минимум 6 символов'); return; }
    if (newPwd !== confirm) { setError('Пароли не совпадают'); return; }
    setSaving(true);
    try {
      await authApi.changePassword({
        current_password: oldPwd,
        new_password: newPwd
      });
      setSuccess(true);
    } catch (e) {
      setError(e.message);
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal" style={{ width: 380 }} onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">
            <span className="md-icon" style={{ marginRight: 8, verticalAlign: 'middle' }}>lock</span>
            Смена пароля
          </span>
          <button className="md-icon-btn" onClick={onClose}>
            <span className="md-icon">close</span>
          </button>
        </div>

        {success ? (
          <div style={{ textAlign: 'center', padding: '24px 0' }}>
            <span className="md-icon" style={{ fontSize: 48, color: '#0f9d58' }}>check_circle</span>
            <p style={{ marginTop: 12, color: 'var(--md-sys-color-on-surface)' }}>Пароль успешно изменён</p>
            <button className="btn btn-primary" style={{ marginTop: 16 }} onClick={onClose}>Закрыть</button>
          </div>
        ) : (
          <>
            {error && (
              <div style={{ color: 'var(--md-sys-color-error)', fontSize: 13, marginBottom: 12, padding: '8px 12px', background: 'color-mix(in srgb, var(--md-sys-color-error) 10%, transparent)', borderRadius: 8 }}>
                {error}
              </div>
            )}
            <div className="form-group">
              <label className="form-label">Текущий пароль</label>
              <input className="form-input" type="password" value={oldPwd} onChange={e => setOldPwd(e.target.value)} />
            </div>
            <div className="form-group">
              <label className="form-label">Новый пароль</label>
              <input className="form-input" type="password" value={newPwd} onChange={e => setNewPwd(e.target.value)} />
            </div>
            <div className="form-group">
              <label className="form-label">Подтвердите пароль</label>
              <input className="form-input" type="password" value={confirm} onChange={e => setConfirm(e.target.value)} />
            </div>
            <div style={{ display: 'flex', gap: 8, justifyContent: 'flex-end', marginTop: 8 }}>
              <button className="btn btn-secondary" onClick={onClose}>Отмена</button>
              <button className="btn btn-primary" onClick={handleSave} disabled={saving}>
                {saving ? 'Сохранение...' : 'Сохранить'}
              </button>
            </div>
          </>
        )}
      </div>
    </div>
  );
}