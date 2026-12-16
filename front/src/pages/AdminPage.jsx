import { useState, useEffect, useRef } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { departmentApi, positionApi, backupApi } from '../api/client';
import TopBar from '../components/TopBar';

function EditableList({ title, items, onCreate, onUpdate, onDelete }) {
  const [newName, setNewName] = useState('');
  const [editingId, setEditingId] = useState(null);
  const [editingName, setEditingName] = useState('');
  const [loading, setLoading] = useState(false);
  const [deletingId, setDeletingId] = useState(null);

  const handleCreate = async () => {
    const name = newName.trim();
    if (!name) return;
    setLoading(true);
    try {
      await onCreate({ name });
      setNewName('');
    } catch (e) {
      alert(e.message);
    } finally {
      setLoading(false);
    }
  };

  const handleUpdate = async (id) => {
    const name = editingName.trim();
    if (!name) return;
    try {
      await onUpdate(id, { name });
      setEditingId(null);
    } catch (e) {
      alert(e.message);
    }
  };

  const handleDelete = async (id) => {
    if (deletingId !== id) { setDeletingId(id); return; }
    try {
      await onDelete(id);
      setDeletingId(null);
    } catch (e) {
      alert(e.message);
      setDeletingId(null);
    }
  };

  const startEdit = (item) => {
    setEditingId(item.id);
    setEditingName(item.name);
    setDeletingId(null);
  };

  return (
    <div className="admin-card">
      <div className="admin-card-header">
        <span className="admin-card-title">{title}</span>
        <span className="admin-card-count">{items.length}</span>
      </div>

      <div className="admin-add-row">
        <input
          className="form-input"
          value={newName}
          onChange={e => setNewName(e.target.value)}
          onKeyDown={e => e.key === 'Enter' && handleCreate()}
          placeholder={`Добавить ${title.toLowerCase()}...`}
          style={{ flex: 1 }}
        />
        <button
          className="btn btn-primary"
          style={{ padding: '8px 16px', fontSize: 13 }}
          onClick={handleCreate}
          disabled={loading || !newName.trim()}
        >
          <span className="md-icon" style={{ fontSize: 16 }}>add</span>
          Добавить
        </button>
      </div>

      <div className="admin-list">
        {items.length === 0 && (
          <div className="admin-empty">Список пуст</div>
        )}
        {items.map(item => (
          <div key={item.id} className="admin-list-item">
            {editingId === item.id ? (
              <>
                <input
                  className="form-input admin-edit-input"
                  value={editingName}
                  onChange={e => setEditingName(e.target.value)}
                  onKeyDown={e => {
                    if (e.key === 'Enter') handleUpdate(item.id);
                    if (e.key === 'Escape') setEditingId(null);
                  }}
                  autoFocus
                />
                <button className="md-icon-btn" title="Сохранить" onClick={() => handleUpdate(item.id)}>
                  <span className="md-icon" style={{ color: 'var(--md-sys-color-primary)' }}>check</span>
                </button>
                <button className="md-icon-btn" title="Отмена" onClick={() => setEditingId(null)}>
                  <span className="md-icon">close</span>
                </button>
              </>
            ) : (
              <>
                <span className="admin-item-name">{item.name}</span>
                <button className="md-icon-btn" title="Редактировать" onClick={() => startEdit(item)}>
                  <span className="md-icon" style={{ fontSize: 18 }}>edit</span>
                </button>
                <button
                  className="md-icon-btn"
                  title={deletingId === item.id ? 'Нажмите ещё раз для подтверждения' : 'Удалить'}
                  onClick={() => handleDelete(item.id)}
                  style={{ color: deletingId === item.id ? 'var(--md-sys-color-error)' : undefined }}
                >
                  <span className="md-icon" style={{ fontSize: 18 }}>
                    {deletingId === item.id ? 'delete_forever' : 'delete'}
                  </span>
                </button>
              </>
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

function formatSize(bytes) {
  if (bytes < 1024) return `${bytes} Б`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} КБ`;
  return `${(bytes / 1024 / 1024).toFixed(1)} МБ`;
}

function formatDate(iso) {
  try {
    return new Date(iso).toLocaleString('ru-RU', {
      day: '2-digit', month: '2-digit', year: 'numeric',
      hour: '2-digit', minute: '2-digit', second: '2-digit',
      timeZone: "Asia/Dhaka"
    });
  } catch { return iso; }
}

function BackupPanel() {
  const [backups, setBackups] = useState([]);
  const [loading, setLoading] = useState(true);
  const [creating, setCreating] = useState(false);
  const [actionId, setActionId] = useState(null); 
  const [confirmRestore, setConfirmRestore] = useState(null);
  const [confirmDelete, setConfirmDelete] = useState(null);
  const [error, setError] = useState(null);
  const [importing, setImporting] = useState(false);
  const importRef = useRef(null);

  const load = async () => {
    try {
      const data = await backupApi.list();
      setBackups(data);
    } catch (e) {
      setError(e.message);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => { load(); }, []);

  const handleCreate = async () => {
    setCreating(true);
    setError(null);
    try {
      const b = await backupApi.create();
      setBackups(prev => [b, ...prev]);
    } catch (e) {
      setError(e.message);
    } finally {
      setCreating(false);
    }
  };

  const handleDownload = async (name) => {
    setActionId(name);
    try {
      const blob = await backupApi.download(name);
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = name;
      a.click();
      URL.revokeObjectURL(url);
    } catch (e) {
      setError(e.message);
    } finally {
      setActionId(null);
    }
  };

  const handleRestore = async (name) => {
    if (confirmRestore !== name) {
      setConfirmRestore(name);
      setConfirmDelete(null);
      return;
    }
    setActionId(name);
    setConfirmRestore(null);
    setError(null);
    try {
      await backupApi.restore(name);
  
      alert(`Восстановление из "${name}" выполнено успешно. Страница будет перезагружена.`);
      window.location.reload();
    } catch (e) {
      setError(e.message);
    } finally {
      setActionId(null);
    }
  };

  const handleDelete = async (name) => {
    if (confirmDelete !== name) {
      setConfirmDelete(name);
      setConfirmRestore(null);
      return;
    }
    setActionId(name);
    setConfirmDelete(null);
    setError(null);
    try {
      await backupApi.delete(name);
      setBackups(prev => prev.filter(b => b.name !== name));
    } catch (e) {
      setError(e.message);
    } finally {
      setActionId(null);
    }
  };

  const handleImport = async (e) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setImporting(true);
    setError(null);
    try {
      await backupApi.import(file);
  
      alert(`Файл "${file.name}" импортирован и применён. Страница будет перезагружена.`);
      window.location.reload();
    } catch (err) {
      setError(err.message);
    } finally {
      setImporting(false);
      e.target.value = '';
    }
  };

  return (
    <div className="admin-card backup-card">
      <div className="admin-card-header">
        <span className="admin-card-title">Резервные копии</span>
        <span className="admin-card-count">{backups.length}</span>
      </div>

      {error && (
        <div className="backup-error">
          <span className="md-icon" style={{ fontSize: 16, flexShrink: 0 }}>error</span>
          {error}
          <button className="md-icon-btn" onClick={() => setError(null)} style={{ marginLeft: 'auto' }}>
            <span className="md-icon" style={{ fontSize: 16 }}>close</span>
          </button>
        </div>
      )}

      <div className="backup-toolbar">
        <button
          className="btn btn-primary"
          style={{ padding: '8px 16px', fontSize: 13 }}
          onClick={handleCreate}
          disabled={creating}
        >
          <span className="md-icon" style={{ fontSize: 16 }}>{creating ? 'sync' : 'add_circle'}</span>
          {creating ? 'Создаю...' : 'Создать бэкап'}
        </button>

        <input
          ref={importRef}
          type="file"
          accept=".sql"
          style={{ display: 'none' }}
          onChange={handleImport}
        />
        <button
          className="btn btn-ghost"
          style={{ padding: '8px 16px', fontSize: 13 }}
          onClick={() => importRef.current?.click()}
          disabled={importing}
        >
          <span className="md-icon" style={{ fontSize: 16 }}>{importing ? 'sync' : 'upload_file'}</span>
          {importing ? 'Импорт...' : 'Импорт из файла'}
        </button>
      </div>

      <div className="backup-list">
        {loading && (
          <div className="admin-empty">
            <span className="md-icon" style={{ animation: 'spin 1s linear infinite' }}>sync</span>
            &nbsp;Загрузка...
          </div>
        )}
        {!loading && backups.length === 0 && (
          <div className="admin-empty">Нет резервных копий</div>
        )}
        {backups.map(b => {
          const busy = actionId === b.name || importing;
          const isConfirmRestore = confirmRestore === b.name;
          const isConfirmDelete = confirmDelete === b.name;
          return (
            <div key={b.name} className={`backup-item${isConfirmRestore || isConfirmDelete ? ' backup-item-confirm' : ''}`}>
              <div className="backup-item-info">
                <span className="backup-item-name">
                  <span className="md-icon" style={{ fontSize: 15, color: 'var(--md-sys-color-secondary)', marginRight: 4 }}>article</span>
                  {b.name}
                </span>
                <span className="backup-item-meta">
                  {formatDate(b.created_at)} · {formatSize(b.size)}
                </span>
              </div>
              <div className="backup-item-actions">
                {(isConfirmRestore || isConfirmDelete) && (
                  <span className="backup-confirm-label">
                    {isConfirmRestore ? 'Откатить БД?' : 'Удалить?'}
                  </span>
                )}

                {/* Restore */}
                <button
                  className="md-icon-btn"
                  title={isConfirmRestore ? 'Подтвердить откат' : 'Откатить до этой копии'}
                  disabled={busy}
                  onClick={() => handleRestore(b.name)}
                  style={{ color: isConfirmRestore ? 'var(--md-sys-color-primary)' : undefined }}
                >
                  <span className="md-icon" style={{ fontSize: 18 }}>
                    {isConfirmRestore ? 'check_circle' : 'restore'}
                  </span>
                </button>

                {/* Download */}
                <button
                  className="md-icon-btn"
                  title="Скачать .sql"
                  disabled={busy}
                  onClick={() => handleDownload(b.name)}
                >
                  <span className="md-icon" style={{ fontSize: 18 }}>download</span>
                </button>

                {/* Delete */}
                <button
                  className="md-icon-btn"
                  title={isConfirmDelete ? 'Подтвердить удаление' : 'Удалить бэкап'}
                  disabled={busy}
                  onClick={() => handleDelete(b.name)}
                  style={{ color: isConfirmDelete ? 'var(--md-sys-color-error)' : undefined }}
                >
                  <span className="md-icon" style={{ fontSize: 18 }}>
                    {isConfirmDelete ? 'delete_forever' : 'delete'}
                  </span>
                </button>

                {/* Cancel confirm */}
                {(isConfirmRestore || isConfirmDelete) && (
                  <button
                    className="md-icon-btn"
                    title="Отмена"
                    onClick={() => { setConfirmRestore(null); setConfirmDelete(null); }}
                  >
                    <span className="md-icon" style={{ fontSize: 18 }}>close</span>
                  </button>
                )}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}

export default function AdminPage() {
  const { user, loading: authLoading, logout } = useAuth();
  const navigate = useNavigate();

  const [departments, setDepartments] = useState([]);
  const [positions, setPositions] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!authLoading && !user) navigate('/login');
  }, [user, authLoading, navigate]);

  useEffect(() => {
    if (!user) return;
    Promise.all([departmentApi.getAll(), positionApi.getAll()])
      .then(([deps, poss]) => { setDepartments(deps); setPositions(poss); })
      .catch(console.error)
      .finally(() => setLoading(false));
  }, [user]);

  const handleLogout = async () => { await logout(); navigate('/'); };

  if (authLoading || !user) return null;

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%' }}>
      <TopBar
        title="Управление справочниками"
        actions={
          <>
            <button
              className="btn btn-ghost"
              style={{ padding: '6px 14px', fontSize: 13 }}
              onClick={() => navigate('/editor')}
            >
              <span className="md-icon" style={{ fontSize: 16 }}>map</span>
              Карта
            </button>
            <button
              className="btn btn-secondary"
              style={{ padding: '6px 14px', fontSize: 13, marginLeft: 4 }}
              onClick={handleLogout}
            >
              <span className="md-icon" style={{ fontSize: 16 }}>logout</span>
              Выйти
            </button>
          </>
        }
      />

      <div className="admin-page">
        {loading ? (
          <div className="page-loading">
            <span className="md-icon" style={{ fontSize: 32, animation: 'spin 1s linear infinite' }}>sync</span>
            Загрузка...
          </div>
        ) : (
          <div className="admin-grid admin-grid-wide">
            <EditableList
              title="Отделы"
              items={departments}
              onCreate={async (body) => {
                const created = await departmentApi.create(body);
                setDepartments(ds => [...ds, created].sort((a, b) => a.name.localeCompare(b.name)));
              }}
              onUpdate={async (id, body) => {
                const updated = await departmentApi.update(id, body);
                setDepartments(ds => ds.map(d => d.id === id ? updated : d).sort((a, b) => a.name.localeCompare(b.name)));
              }}
              onDelete={async (id) => {
                await departmentApi.delete(id);
                setDepartments(ds => ds.filter(d => d.id !== id));
              }}
            />
            <EditableList
              title="Должности"
              items={positions}
              onCreate={async (body) => {
                const created = await positionApi.create(body);
                setPositions(ps => [...ps, created].sort((a, b) => a.name.localeCompare(b.name)));
              }}
              onUpdate={async (id, body) => {
                const updated = await positionApi.update(id, body);
                setPositions(ps => ps.map(p => p.id === id ? updated : p).sort((a, b) => a.name.localeCompare(b.name)));
              }}
              onDelete={async (id) => {
                await positionApi.delete(id);
                setPositions(ps => ps.filter(p => p.id !== id));
              }}
            />
            <BackupPanel />
          </div>
        )}
      </div>
    </div>
  );
}