import { useState, useEffect, useCallback } from 'react';
import { useNavigate } from 'react-router-dom';
import { mapApi } from '../api/client';
import TopBar from '../components/TopBar';
import MapFormModal from '../components/MapFormModal';
import ChangePasswordModal from '../components/ChangePasswordModal';
import { useAuth } from '../context/AuthContext';
import './HomePage.css';

export default function HomePage() {
  const { user } = useAuth();
  const navigate = useNavigate();

  const [maps, setMaps] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [showCreate, setShowCreate] = useState(false);
  const [showChangePwd, setShowChangePwd] = useState(false);
  const [editingMap, setEditingMap] = useState(null);
  const [deleteConfirmId, setDeleteConfirmId] = useState(null);
  const [busyId, setBusyId] = useState(null);

  const isAdmin = user?.role === 'admin';
  const canEdit = user && ['admin', 'mod'].includes(user.role);

  const loadMaps = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const data = await mapApi.getMaps();
      setMaps(data);
    } catch (e) {
      console.error('Не удалось загрузить карты:', e);
      setError(e.message || 'Не удалось загрузить карты');
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    loadMaps();
  }, [loadMaps]);

  const handleCreate = async (name) => {
    const created = await mapApi.createMap({ name });
    setMaps(ms => [...ms, created]);
    navigate(`/maps/${created.id}/edit`);
  };

  const handleRename = async (name) => {
    const updated = await mapApi.updateMap(editingMap.id, { name });
    setMaps(ms => ms.map(m => (m.id === updated.id ? updated : m)));
  };

  const handleDelete = async (e, officeMap) => {
    e.stopPropagation();
    if (deleteConfirmId !== officeMap.id) {
      setDeleteConfirmId(officeMap.id);
      return;
    }
    setBusyId(officeMap.id);
    try {
      await mapApi.deleteMap(officeMap.id);
      setMaps(ms => ms.filter(m => m.id !== officeMap.id));
      setDeleteConfirmId(null);
    } catch (err) {
      alert(err.message || 'Не удалось удалить карту');
    } finally {
      setBusyId(null);
    }
  };

  const openMap = (id) => navigate(`/maps/${id}`);

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%' }}>
      <TopBar
        title="Карты"
        actions={
          <>
            {canEdit && (
              <button
                className="btn btn-primary"
                style={{ padding: '6px 14px', fontSize: 13 }}
                onClick={() => setShowCreate(true)}
                title="Создать новую карту"
              >
                <span className="md-icon" style={{ fontSize: 16 }}>add</span>
                Новая карта
              </button>
            )}
            {canEdit && (
              <button
                className="btn btn-ghost"
                style={{ padding: '6px 14px', fontSize: 13 }}
                onClick={() => navigate('/feedback')}
                title="Сообщения об ошибках"
              >
                <span className="md-icon" style={{ fontSize: 16 }}>bug_report</span>
                Репорты
              </button>
            )}
            {isAdmin && (
              <button
                className="btn btn-ghost"
                style={{ padding: '6px 14px', fontSize: 13 }}
                onClick={() => navigate('/users')}
                title="Управление пользователями"
              >
                <span className="md-icon" style={{ fontSize: 16 }}>manage_accounts</span>
                Пользователи
              </button>
            )}
            {isAdmin && (
              <button
                className="btn btn-ghost"
                style={{ padding: '6px 14px', fontSize: 13 }}
                onClick={() => navigate('/admin')}
                title="Управление справочниками"
              >
                <span className="md-icon" style={{ fontSize: 16 }}>settings</span>
                Данные
              </button>
            )}
            <button
              className="btn btn-ghost"
              style={{ padding: '6px 14px', fontSize: 13 }}
              onClick={() => setShowChangePwd(true)}
              title="Сменить пароль"
            >
              <span className="md-icon" style={{ fontSize: 16 }}>lock</span>
              Пароль
            </button>
          </>
        }
      />

      <div className="maps-page">
        <div className="maps-page-inner">
          {error && (
            <div className="maps-error">
              <span className="md-icon" style={{ fontSize: 16, flexShrink: 0 }}>error</span>
              <span>{error}</span>
              <button className="md-icon-btn" onClick={() => setError(null)} style={{ marginLeft: 'auto' }}>
                <span className="md-icon" style={{ fontSize: 16 }}>close</span>
              </button>
            </div>
          )}

          {loading ? (
            <div className="page-loading" style={{ minHeight: 320 }}>
              <span className="md-icon" style={{ fontSize: 32, animation: 'spin 1s linear infinite' }}>sync</span>
              Загрузка...
            </div>
          ) : maps.length === 0 ? (
            <div className="maps-empty">
              <span className="md-icon" style={{ fontSize: 64, color: 'var(--md-sys-color-outline)', opacity: 0.7 }}>map</span>
              <p style={{ fontSize: 15, color: 'var(--md-sys-color-on-surface-variant)' }}>
                Карт пока нет
              </p>
              {canEdit && (
                <button className="btn btn-primary" onClick={() => setShowCreate(true)}>
                  <span className="md-icon" style={{ fontSize: 16 }}>add</span>
                  Создать карту
                </button>
              )}
            </div>
          ) : (
            <div className="maps-grid">
              {maps.map(officeMap => {
                const isConfirm = deleteConfirmId === officeMap.id;
                const isBusy = busyId === officeMap.id;
                return (
                  <div
                    key={officeMap.id}
                    className={`map-card${isConfirm ? ' map-card-confirm' : ''}`}
                    onClick={() => openMap(officeMap.id)}
                    role="button"
                    tabIndex={0}
                    onKeyDown={e => {
                      if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        openMap(officeMap.id);
                      }
                    }}
                  >
                    <div className="map-card-thumb">
                      {officeMap.background ? (
                        <img src={officeMap.background} alt="" draggable={false} />
                      ) : (
                        <span className="md-icon map-card-placeholder">map</span>
                      )}

                      {canEdit && (
                        <div className="map-card-actions">
                          <button
                            className="md-icon-btn map-card-action"
                            title="Переименовать"
                            onClick={e => {
                              e.stopPropagation();
                              setEditingMap(officeMap);
                              setDeleteConfirmId(null);
                            }}
                          >
                            <span className="md-icon" style={{ fontSize: 18 }}>edit</span>
                          </button>
                          <button
                            className="md-icon-btn map-card-action map-card-action-danger"
                            title={isConfirm ? 'Нажмите ещё раз для подтверждения' : 'Удалить карту'}
                            disabled={isBusy}
                            onClick={e => handleDelete(e, officeMap)}
                          >
                            <span className="md-icon" style={{ fontSize: 18 }}>
                              {isConfirm ? 'delete_forever' : 'delete'}
                            </span>
                          </button>
                        </div>
                      )}
                    </div>

                    <div className="map-card-body">
                      <div className="map-card-title">{officeMap.name}</div>
                      <div className="map-card-meta">
                        <span className="map-card-meta-item">
                          <span className="md-icon" style={{ fontSize: 15 }}>table_restaurant</span>
                          Столов: {officeMap.desk_count}
                        </span>
                        <span className="map-card-meta-item">
                          <span className="md-icon" style={{ fontSize: 15 }}>print</span>
                          Принтеров: {officeMap.printer_count}
                        </span>
                        <span className="map-card-meta-item">
                          <span className="md-icon" style={{ fontSize: 15 }}>title</span>
                          Надписей: {officeMap.label_count}
                        </span>
                      </div>
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      </div>

      {showCreate && (
        <MapFormModal
          onSave={handleCreate}
          onClose={() => setShowCreate(false)}
        />
      )}

      {editingMap && (
        <MapFormModal
          map={editingMap}
          onSave={handleRename}
          onClose={() => setEditingMap(null)}
        />
      )}

      {showChangePwd && (
        <ChangePasswordModal onClose={() => setShowChangePwd(false)} />
      )}
    </div>
  );
}
