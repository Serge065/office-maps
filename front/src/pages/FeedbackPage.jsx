import { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { feedbackApi } from '../api/client';
import TopBar from '../components/TopBar';

function formatDate(iso) {
  try {
    return new Date(iso).toLocaleString('ru-RU', {
      day: '2-digit', month: '2-digit', year: 'numeric',
      hour: '2-digit', minute: '2-digit',
    });
  } catch { return iso; }
}

export default function FeedbackPage() {
  const { user, loading: authLoading } = useAuth();
  const navigate = useNavigate();

  const [reports, setReports] = useState([]);
  const [loading, setLoading] = useState(true);
  const [deletingId, setDeletingId] = useState(null);
  const [filter, setFilter] = useState('all'); // 'all' | 'unread' | 'read'

  useEffect(() => {
    if (!authLoading && !user) navigate('/login');
  }, [user, authLoading, navigate]);

  useEffect(() => {
    if (!user) return;
    feedbackApi.getAll()
      .then(data => setReports(data))
      .catch(console.error)
      .finally(() => setLoading(false));
  }, [user]);

  const handleMarkRead = async (id) => {
    try {
      const updated = await feedbackApi.markRead(id);
      setReports(rs => rs.map(r => r.id === id ? updated : r));
    } catch (e) {
      console.error(e);
    }
  };

  const handleDelete = async (id) => {
    if (deletingId !== id) { setDeletingId(id); return; }
    try {
      await feedbackApi.delete(id);
      setReports(rs => rs.filter(r => r.id !== id));
      setDeletingId(null);
    } catch (e) {
      console.error(e);
      setDeletingId(null);
    }
  };

  const handleMarkAllRead = async () => {
    const unread = reports.filter(r => !r.is_read);
    await Promise.all(unread.map(r => feedbackApi.markRead(r.id)));
    setReports(rs => rs.map(r => ({ ...r, is_read: true })));
  };

  const filtered = reports.filter(r => {
    if (filter === 'unread') return !r.is_read;
    if (filter === 'read') return r.is_read;
    return true;
  });

  const unreadCount = reports.filter(r => !r.is_read).length;

  if (authLoading || !user) return null;

  return (
    <div style={{ display: 'flex', flexDirection: 'column', height: '100%' }}>
      <TopBar
        title="Сообщения об ошибках"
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
            {user.role === 'admin' && (
              <button
                className="btn btn-ghost"
                style={{ padding: '6px 14px', fontSize: 13 }}
                onClick={() => navigate('/users')}
              >
                <span className="md-icon" style={{ fontSize: 16 }}>manage_accounts</span>
                Пользователи
              </button>
            )}
          </>
        }
      />

      <div style={{ flex: 1, overflowY: 'auto', padding: 24 }}>
        <div style={{ maxWidth: 820, margin: '0 auto' }}>

          {/* Header row */}
          <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 20 }}>
            <h2 style={{ fontSize: 20, fontFamily: 'var(--font-title)', fontWeight: 500, flex: 1 }}>
              Входящие
              {unreadCount > 0 && (
                <span style={{
                  marginLeft: 10, fontSize: 12, fontWeight: 600,
                  background: 'var(--md-sys-color-primary)',
                  color: 'var(--md-sys-color-on-primary)',
                  borderRadius: 12, padding: '2px 8px',
                }}>
                  {unreadCount} новых
                </span>
              )}
            </h2>

            {/* Filter tabs */}
            <div style={{ display: 'flex', gap: 4, background: 'var(--md-sys-color-surface-variant)', borderRadius: 8, padding: 3 }}>
              {[['all', 'Все'], ['unread', 'Непрочитанные'], ['read', 'Прочитанные']].map(([val, label]) => (
                <button
                  key={val}
                  onClick={() => setFilter(val)}
                  style={{
                    padding: '5px 12px', fontSize: 12, fontWeight: 500, border: 'none',
                    borderRadius: 6, cursor: 'pointer', transition: 'all 0.15s',
                    background: filter === val ? 'var(--md-sys-color-surface)' : 'transparent',
                    color: filter === val ? 'var(--md-sys-color-primary)' : 'var(--md-sys-color-on-surface-variant)',
                    boxShadow: filter === val ? 'var(--md-elevation-1)' : 'none',
                  }}
                >
                  {label}
                </button>
              ))}
            </div>

            {unreadCount > 0 && (
              <button className="btn btn-ghost" style={{ padding: '5px 12px', fontSize: 12 }} onClick={handleMarkAllRead}>
                <span className="md-icon" style={{ fontSize: 15 }}>done_all</span>
                Прочитать все
              </button>
            )}
          </div>

          {/* Content */}
          {loading ? (
            <div className="page-loading">
              <span className="md-icon" style={{ fontSize: 32, animation: 'spin 1s linear infinite' }}>sync</span>
              Загрузка...
            </div>
          ) : filtered.length === 0 ? (
            <div style={{
              textAlign: 'center', padding: '60px 0',
              color: 'var(--md-sys-color-on-surface-variant)', fontSize: 14,
            }}>
              <span className="md-icon" style={{ fontSize: 48, display: 'block', marginBottom: 12, opacity: 0.4 }}>inbox</span>
              {filter === 'all' ? 'Сообщений пока нет' : 'Нет сообщений в этой категории'}
            </div>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
              {filtered.map(report => (
                <div
                  key={report.id}
                  style={{
                    background: 'var(--md-sys-color-surface)',
                    borderRadius: 12,
                    padding: '16px 20px',
                    boxShadow: 'var(--md-elevation-1)',
                    borderLeft: report.is_read ? '3px solid transparent' : '3px solid var(--md-sys-color-primary)',
                    transition: 'box-shadow 0.15s',
                  }}
                >
                  {/* Top row */}
                  <div style={{ display: 'flex', alignItems: 'flex-start', gap: 10, marginBottom: 10 }}>
                    <span className="md-icon" style={{
                      fontSize: 18, flexShrink: 0, marginTop: 1,
                      color: report.is_read ? 'var(--md-sys-color-on-surface-variant)' : 'var(--md-sys-color-primary)',
                    }}>
                      {report.is_read ? 'mark_email_read' : 'mark_email_unread'}
                    </span>
                    <div style={{ flex: 1 }}>
                      <p style={{
                        fontSize: 14, lineHeight: 1.6, whiteSpace: 'pre-wrap',
                        color: 'var(--md-sys-color-on-surface)',
                      }}>
                        {report.message}
                      </p>
                    </div>
                  </div>

                  {/* Meta row */}
                  <div style={{ display: 'flex', alignItems: 'center', gap: 16, paddingLeft: 28 }}>
                    <span style={{ fontSize: 12, color: 'var(--md-sys-color-on-surface-variant)' }}>
                      <span className="md-icon" style={{ fontSize: 13, verticalAlign: 'middle', marginRight: 4 }}>schedule</span>
                      {formatDate(report.created_at)}
                    </span>
                    {report.contact && (
                      <span style={{ fontSize: 12, color: 'var(--md-sys-color-on-surface-variant)' }}>
                        <span className="md-icon" style={{ fontSize: 13, verticalAlign: 'middle', marginRight: 4 }}>person</span>
                        {report.contact}
                      </span>
                    )}
                    <span style={{ flex: 1 }} />

                    {/* Actions */}
                    {!report.is_read && (
                      <button
                        className="md-icon-btn"
                        title="Пометить прочитанным"
                        onClick={() => handleMarkRead(report.id)}
                        style={{ width: 32, height: 32 }}
                      >
                        <span className="md-icon" style={{ fontSize: 16 }}>done</span>
                      </button>
                    )}
                    <button
                      className="md-icon-btn"
                      title={deletingId === report.id ? 'Нажмите ещё раз для подтверждения' : 'Удалить'}
                      onClick={() => handleDelete(report.id)}
                      style={{
                        width: 32, height: 32,
                        color: deletingId === report.id ? 'var(--md-sys-color-error)' : undefined,
                      }}
                    >
                      <span className="md-icon" style={{ fontSize: 16 }}>
                        {deletingId === report.id ? 'delete_forever' : 'delete'}
                      </span>
                    </button>
                    {deletingId === report.id && (
                      <button
                        className="md-icon-btn"
                        title="Отмена"
                        onClick={() => setDeletingId(null)}
                        style={{ width: 32, height: 32 }}
                      >
                        <span className="md-icon" style={{ fontSize: 16 }}>close</span>
                      </button>
                    )}
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}