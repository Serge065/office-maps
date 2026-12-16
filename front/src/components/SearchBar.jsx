import { useState, useRef, useEffect } from 'react';
import './SearchBar.css';

function matchesPerson(person, query) {
  const q = query.toLowerCase();
  const s = (v) => (v || '').toLowerCase();
  return (
    s(person.full_name).includes(q) ||
    s(person.short_name).includes(q) ||
    s(person.email).includes(q) ||
    (person.phone || '').includes(q) ||
    s(person.department).includes(q) ||
    s(person.position).includes(q)
  );
}

function matchesPrinter(printer, query) {
  const q = query.toLowerCase();
  const s = (v) => (v || '').toLowerCase();
  return (
    s(printer.name).includes(q) ||
    s(printer.location).includes(q) ||
    s(printer.ip_address).includes(q)
  );
}

export default function SearchBar({ desks, printers = [], onSelectDesk, onSelectPrinter }) {
  const [query, setQuery] = useState('');
  const [open, setOpen] = useState(false);
  const ref = useRef(null);

  const trimmed = query.trim();

  const personResults = trimmed.length < 1 ? [] : desks.flatMap(desk =>
    desk.persons
      .filter(p => matchesPerson(p, query))
      .map(p => ({ type: 'person', desk, person: p }))
  );

  const printerResults = trimmed.length < 1 ? [] : printers
    .filter(p => matchesPrinter(p, query))
    .map(p => ({ type: 'printer', printer: p }));

  const results = [...personResults, ...printerResults].slice(0, 10);

  useEffect(() => {
    const handler = (e) => {
      if (ref.current && !ref.current.contains(e.target)) setOpen(false);
    };
    document.addEventListener('mousedown', handler);
    return () => document.removeEventListener('mousedown', handler);
  }, []);

  const handleSelect = (item) => {
    if (item.type === 'person') {
      onSelectDesk(item.desk);
    } else if (item.type === 'printer') {
      onSelectPrinter?.(item.printer);
    }
    setQuery('');
    setOpen(false);
  };

  return (
    <div className="search-bar" ref={ref}>
      <span className="md-icon search-icon">search</span>
      <input
        className="search-input"
        type="text"
        placeholder="Поиск по имени, email, принтеру..."
        value={query}
        onChange={e => { setQuery(e.target.value); setOpen(true); }}
        onFocus={() => setOpen(true)}
      />
      {query && (
        <button className="md-icon-btn search-clear" onClick={() => { setQuery(''); setOpen(false); }}>
          <span className="md-icon" style={{ fontSize: 18 }}>close</span>
        </button>
      )}

      {open && results.length > 0 && (
        <div className="search-dropdown">
          {results.map((item, i) => {
            if (item.type === 'person') {
              const { person } = item;
              return (
                <button
                  key={`p-${i}`}
                  className="search-result-item"
                  onClick={() => handleSelect(item)}
                >
                  <span className="md-icon" style={{ fontSize: 16, color: 'var(--md-sys-color-primary)', flexShrink: 0 }}>
                    person
                  </span>
                  <div className="search-result-info">
                    <div className="search-result-name">{person.full_name}</div>
                    <div className="search-result-sub">
                      {[person.position, person.department].filter(Boolean).join(' · ')}
                      {person.email && ` · ${person.email}`}
                    </div>
                  </div>
                </button>
              );
            }

            const { printer } = item;
            return (
              <button
                key={`pr-${i}`}
                className="search-result-item"
                onClick={() => handleSelect(item)}
              >
                <span className="md-icon" style={{ fontSize: 16, color: 'var(--md-sys-color-secondary)', flexShrink: 0 }}>
                  print
                </span>
                <div className="search-result-info">
                  <div className="search-result-name">{printer.name}</div>
                  <div className="search-result-sub">
                    {[printer.location, printer.ip_address].filter(Boolean).join(' · ')}
                  </div>
                </div>
              </button>
            );
          })}
        </div>
      )}

      {open && trimmed.length >= 1 && results.length === 0 && (
        <div className="search-dropdown">
          <div className="search-empty">Ничего не найдено</div>
        </div>
      )}
    </div>
  );
}