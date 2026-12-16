import { useState } from 'react';
import './DeskModal.css';

const empty = () => ({ name: 'Принтер', location: '', ip_address: '' });

export default function PrinterEditModal({ printer, onSave, onDelete, onClose }) {
  const [form, setForm] = useState(
    printer
      ? { name: printer.name ?? 'Принтер', location: printer.location ?? '', ip_address: printer.ip_address ?? '' }
      : empty()
  );
  const [saving, setSaving] = useState(false);
  const [deleting, setDeleting] = useState(false);
  const [confirmDelete, setConfirmDelete] = useState(false);

  const set = (field, value) => setForm(f => ({ ...f, [field]: value }));

  const handleSave = async () => {
    setSaving(true);
    try {
      await onSave({
        name: form.name.trim() || 'Принтер',
        location: form.location.trim() || null,
        ip_address: form.ip_address.trim() || null,
      });
      onClose();
    } catch (e) {
      alert(e.message);
    } finally {
      setSaving(false);
    }
  };

  const handleDelete = async () => {
    if (!confirmDelete) { setConfirmDelete(true); return; }
    setDeleting(true);
    try {
      await onDelete(printer.id);
      onClose();
    } catch (e) {
      alert(e.message);
    } finally {
      setDeleting(false);
    }
  };

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal" style={{ width: 460 }} onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">{printer ? 'Редактировать принтер' : 'Новый принтер'}</span>
          <button className="md-icon-btn" onClick={onClose}>
            <span className="md-icon">close</span>
          </button>
        </div>

        <div className="form-group">
          <label className="form-label">Название</label>
          <input className="form-input" value={form.name} onChange={e => set('name', e.target.value)} placeholder="Kyocera..." />
        </div>
        <div className="form-group">
          <label className="form-label">Местоположение</label>
          <input className="form-input" value={form.location} onChange={e => set('location', e.target.value)} placeholder="Отдел..." />
        </div>
        <div className="form-group">
          <label className="form-label">IP-адрес</label>
          <input className="form-input" value={form.ip_address} onChange={e => set('ip_address', e.target.value)} placeholder="10.20.3.*" />
        </div>

        <div className="modal-actions">
          {printer && (
            <button className="btn btn-danger" onClick={handleDelete} disabled={deleting}>
              <span className="md-icon" style={{ fontSize: 16 }}>delete</span>
              {confirmDelete ? 'Подтвердить удаление' : 'Удалить'}
            </button>
          )}
          <div style={{ flex: 1 }} />
          <button className="btn btn-secondary" onClick={onClose}>Отмена</button>
          <button className="btn btn-primary" onClick={handleSave} disabled={saving}>
            {saving ? 'Сохранение...' : 'Сохранить'}
          </button>
        </div>
      </div>
    </div>
  );
}