import { useState } from 'react';
import { feedbackApi } from '../api/client';

export default function FeedbackModal({ onClose }) {
  const [message, setMessage] = useState('');
  const [contact, setContact] = useState('');
  const [loading, setLoading] = useState(false);
  const [done, setDone] = useState(false);
  const [error, setError] = useState('');

  const handleSubmit = async () => {
    const text = message.trim();
    if (!text) return;
    setLoading(true);
    setError('');
    try {
      await feedbackApi.submit({ message: text, contact: contact.trim() || null });
      setDone(true);
    } catch (e) {
      setError(e.message || 'Не удалось отправить сообщение');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal" style={{ width: 440 }} onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">
            Сообщить об ошибке
          </span>
          <button className="md-icon-btn" onClick={onClose} title="Закрыть">
            <span className="md-icon">close</span>
          </button>
        </div>

        {done ? (
          <div style={{ textAlign: 'center', padding: '24px 0' }}>
            <span className="md-icon" style={{ fontSize: 48, color: 'var(--md-sys-color-primary)', display: 'block', marginBottom: 12 }}>check_circle</span>
            <p style={{ fontSize: 13, color: 'var(--md-sys-color-on-surface-variant)' }}>Ваше сообщение отправлено.</p>
            <button className="btn btn-primary" style={{ marginTop: 20 }} onClick={onClose}>Закрыть</button>
          </div>
        ) : (
          <>
            {error && (
              <div style={{
                display: 'flex', alignItems: 'center', gap: 8,
                padding: '10px 12px', marginBottom: 14,
                background: 'color-mix(in srgb, var(--md-sys-color-error) 10%, transparent)',
                border: '1px solid color-mix(in srgb, var(--md-sys-color-error) 30%, transparent)',
                borderRadius: 8, fontSize: 13, color: 'var(--md-sys-color-error)',
              }}>
                <span className="md-icon" style={{ fontSize: 16 }}>error_outline</span>
                {error}
              </div>
            )}

            <div className="form-group">
              <label className="form-label">Опишите проблему *</label>
              <textarea
                className="form-input"
                rows={5}
                style={{ resize: 'vertical', minHeight: 100 }}
                placeholder="Проблема заключается в ..."
                value={message}
                onChange={e => setMessage(e.target.value)}
                autoFocus
              />
            </div>

            <div style={{ display: 'flex', gap: 8, justifyContent: 'flex-end', marginTop: 4 }}>
              <button className="btn btn-secondary" onClick={onClose} disabled={loading}>
                Отмена
              </button>
              <button
                className="btn btn-primary"
                onClick={handleSubmit}
                disabled={loading || !message.trim()}
              >
                {loading
                  ? <><span className="md-icon" style={{ fontSize: 16, animation: 'spin 1s linear infinite' }}>sync</span> Отправка...</>
                  : <><span className="md-icon" style={{ fontSize: 16 }}>send</span> Отправить</>
                }
              </button>
            </div>
          </>
        )}
      </div>
    </div>
  );
}