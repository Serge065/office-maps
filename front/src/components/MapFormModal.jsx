import { useState } from 'react';
import './DeskModal.css';

export default function MapFormModal({ map, onSave, onClose }) {
  const [name, setName] = useState(map?.name ?? '');
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState('');

  const handleSave = async () => {
    const trimmed = name.trim();
    if (!trimmed) return;
    setSaving(true);
    setError('');
    try {
      await onSave(trimmed);
      onClose();
    } catch (e) {
      setError(e.message || 'Не удалось сохранить');
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal" style={{ width: 400 }} onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">
            {map ? 'Переименовать карту' : 'Новая карта'}
          </span>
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
          <label className="form-label">Название карты</label>
          <input
            className="form-input"
            value={name}
            maxLength={200}
            onChange={e => setName(e.target.value)}
            onKeyDown={e => e.key === 'Enter' && handleSave()}
            placeholder="Например: Этаж 3"
            autoFocus
          />
        </div>

        <div className="modal-actions">
          <div style={{ flex: 1 }} />
          <button className="btn btn-secondary" onClick={onClose} disabled={saving}>Отмена</button>
          <button className="btn btn-primary" onClick={handleSave} disabled={saving || !name.trim()}>
            {saving ? 'Сохранение...' : (map ? 'Сохранить' : 'Создать')}
          </button>
        </div>
      </div>
    </div>
  );
}
