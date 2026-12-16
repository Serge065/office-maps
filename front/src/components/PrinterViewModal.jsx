import './DeskModal.css';

export default function PrinterViewModal({ printer, onClose }) {
  if (!printer) return null;

  const webUrl = printer.ip_address
    ? (printer.ip_address.startsWith('http')
        ? printer.ip_address
        : `http://${printer.ip_address}`)
    : null;

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal" style={{ width: 400 }} onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <span className="modal-title">Принтер</span>
          <button className="md-icon-btn" onClick={onClose}>
            <span className="md-icon">close</span>
          </button>
        </div>

        <div className="printer-view-name">{printer.name}</div>

        <div className="person-fields" style={{ marginTop: 12 }}>
          {printer.location && (
            <div className="person-field">
              <span className="md-icon person-field-icon">place</span>
              <span>{printer.location}</span>
            </div>
          )}
          {printer.ip_address && (
            <div className="person-field">
              <span className="md-icon person-field-icon">lan</span>
              <span>{printer.ip_address}</span>
            </div>
          )}
        </div>

        {webUrl && (
          <a
            className="btn btn-primary"
            style={{ marginTop: 20, width: '100%', justifyContent: 'center' }}
            href={webUrl}
            target="_blank"
            rel="noopener noreferrer"
          >
            <span className="md-icon" style={{ fontSize: 16 }}>open_in_new</span>
            Открыть веб-интерфейс
          </a>
        )}
      </div>
    </div>
  );
}