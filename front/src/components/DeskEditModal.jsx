import { useState, useEffect } from 'react';
import { departmentApi, positionApi } from '../api/client';
import './DeskModal.css';

const emptyPerson = () => ({
  full_name: '',
  short_name: '',
  email: '',
  phone: '',
  position_id: null,
  department_id: null,
});

function generateShortName(fullName) {
  const parts = fullName.trim().split(/\s+/).filter(Boolean);
  if (parts.length < 2) return '';
  if (parts.length === 2) {
    const [last, first] = parts;
    return `${first[0].toUpperCase()}. ${last}`;
  }
  const [last, first, middle] = parts;
  return `${first[0].toUpperCase()}.${middle[0].toUpperCase()}. ${last}`;
}

export default function DeskEditModal({ desk, onSave, onDelete, onClose }) {
  const [persons, setPersons] = useState(
    desk?.persons?.length > 0
      ? desk.persons.map(p => ({
          full_name: p.full_name ?? '',
          short_name: p.short_name ?? '',
          email: p.email ?? '',
          phone: p.phone ?? '',
          position_id: p.position_id ?? null,
          department_id: p.department_id ?? null,
        }))
      : [emptyPerson()]
  );
  const [saving, setSaving] = useState(false);
  const [deleting, setDeleting] = useState(false);
  const [confirmDelete, setConfirmDelete] = useState(false);

  const [departments, setDepartments] = useState([]);
  const [positions, setPositions] = useState([]);

  useEffect(() => {
    departmentApi.getAll().then(setDepartments).catch(console.error);
    positionApi.getAll().then(setPositions).catch(console.error);
  }, []);

  const updatePerson = (i, field, value) => {
    setPersons(ps => ps.map((p, idx) => {
      if (idx !== i) return p;
      const updated = { ...p, [field]: value };

      if (field === 'full_name') {
        const prevAuto = generateShortName(p.full_name);
        const isAutoOrEmpty = p.short_name === '' || p.short_name === prevAuto;
        if (isAutoOrEmpty) {
          updated.short_name = generateShortName(value);
        }
      }

      return updated;
    }));
  };

  const addPerson = () => setPersons(ps => [...ps, emptyPerson()]);
  const removePerson = (i) => setPersons(ps => ps.filter((_, idx) => idx !== i));

  const handleSave = async () => {
    setSaving(true);
    try {
      await onSave({
        persons: persons
          .filter(p => p.full_name.trim())
          .map(p => ({
            ...p,
            position_id: p.position_id || null,
            department_id: p.department_id || null,
          })),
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
      await onDelete(desk.id);
      onClose();
    } catch (e) {
      alert(e.message);
    } finally {
      setDeleting(false);
    }
  };

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal modal-wide" onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">
            {desk ? `Редактировать стол` : 'Новый стол'}
          </span>
          <button className="md-icon-btn" onClick={onClose}>
            <span className="md-icon">close</span>
          </button>
        </div>

        <div className="persons-section-header">
          <span style={{ fontWeight: 500, fontSize: 14 }}>Сотрудники</span>
          <button className="btn btn-ghost" style={{ padding: '4px 12px', fontSize: 13 }} onClick={addPerson}>
            <span className="md-icon" style={{ fontSize: 16 }}>person_add</span>
            Добавить
          </button>
        </div>

        {persons.map((p, i) => (
          <div key={i} className="person-edit-card">
            <div className="person-edit-header">
              <span style={{ fontWeight: 500, fontSize: 13, color: 'var(--md-sys-color-on-surface-variant)' }}>
                Сотрудник {persons.length > 1 ? i + 1 : ''}
              </span>
              {persons.length > 1 && (
                <button className="md-icon-btn" style={{ width: 28, height: 28 }} onClick={() => removePerson(i)}>
                  <span className="md-icon" style={{ fontSize: 16 }}>delete</span>
                </button>
              )}
            </div>
            <div className="person-edit-grid">
              <div className="form-group">
                <label className="form-label">Полное ФИО *</label>
                <input
                  className="form-input"
                  value={p.full_name}
                  onChange={e => updatePerson(i, 'full_name', e.target.value)}
                  placeholder="Иванов Иван Иванович"
                />
              </div>
              <div className="form-group">
                <label className="form-label">
                  И.О. Фамилия (на столе)
                  <span style={{ marginLeft: 4, fontSize: 10, color: 'var(--md-sys-color-secondary)', fontWeight: 400 }}>
                    авто
                  </span>
                </label>
                <input
                  className="form-input"
                  value={p.short_name}
                  onChange={e => updatePerson(i, 'short_name', e.target.value)}
                  placeholder="И.И. Иванов"
                />
              </div>
              <div className="form-group">
                <label className="form-label">Email</label>
                <input className="form-input" value={p.email} onChange={e => updatePerson(i, 'email', e.target.value)} placeholder="ivanov@company.ru" />
              </div>
              <div className="form-group">
                <label className="form-label">Внутренний телефон</label>
                <input className="form-input" value={p.phone} onChange={e => updatePerson(i, 'phone', e.target.value)} placeholder="1234" />
              </div>
              <div className="form-group">
                <label className="form-label">Должность</label>
                <select
                  className="form-input"
                  value={p.position_id ?? ''}
                  onChange={e => updatePerson(i, 'position_id', e.target.value ? Number(e.target.value) : null)}
                >
                  <option value="">— не выбрана —</option>
                  {positions.map(pos => (
                    <option key={pos.id} value={pos.id}>{pos.name}</option>
                  ))}
                </select>
              </div>
              <div className="form-group">
                <label className="form-label">Отдел</label>
                <select
                  className="form-input"
                  value={p.department_id ?? ''}
                  onChange={e => updatePerson(i, 'department_id', e.target.value ? Number(e.target.value) : null)}
                >
                  <option value="">— не выбран —</option>
                  {departments.map(dep => (
                    <option key={dep.id} value={dep.id}>{dep.name}</option>
                  ))}
                </select>
              </div>
            </div>
          </div>
        ))}

        <div className="modal-actions">
          {desk && (
            <button className="btn btn-danger" onClick={handleDelete} disabled={deleting}>
              <span className="md-icon" style={{ fontSize: 16 }}>delete</span>
              {confirmDelete ? 'Подтвердить удаление' : 'Удалить стол'}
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