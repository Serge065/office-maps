import './DeskModal.css';

export default function DeskViewModal({ desk, onClose }) {
  if (!desk) return null;

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal" onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">
            Информация о столе
          </span>
          <button className="md-icon-btn" onClick={onClose}>
            <span className="md-icon">close</span>
          </button>
        </div>

        {desk.persons.length === 0 ? (
          <p style={{ color: 'var(--md-sys-color-on-surface-variant)', textAlign: 'center', padding: '24px 0' }}>
            Нет сотрудников
          </p>
        ) : (
          desk.persons.map((p, i) => (
            <div key={p.id} className="person-card">
              {desk.persons.length > 1 && (
                <div className="person-index">{i + 1}</div>
              )}
              <div className="person-name">{p.full_name}</div>
              <div className="person-fields">
                {p.position && (
                  <div className="person-field">
                    <span className="md-icon person-field-icon">work</span>
                    <span>{p.position}</span>
                  </div>
                )}
                {p.department && (
                  <div className="person-field">
                    <span className="md-icon person-field-icon">corporate_fare</span>
                    <span>{p.department}</span>
                  </div>
                )}
                {p.email && (
                  <div className="person-field">
                    <span className="md-icon person-field-icon">email</span>
                    <a href={`mailto:${p.email}`}>{p.email}</a>
                  </div>
                )}
                {p.phone && (
                  <div className="person-field">
                    <span className="md-icon person-field-icon">phone</span>
                    <span>{p.phone}</span>
                  </div>
                )}
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}