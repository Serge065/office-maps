const API_URL = import.meta.env.VITE_API_URL || '/api';

let _accessToken = null;
let _onUnauth = null;

export function setAccessToken(token) { _accessToken = token; }
export function getAccessToken() { return _accessToken; }
export function setUnauthHandler(fn) { _onUnauth = fn; }

async function request(method, path, body, retried = false) {
  const headers = { 'Content-Type': 'application/json' };
  if (_accessToken) headers['Authorization'] = `Bearer ${_accessToken}`;

  const res = await fetch(`${API_URL}${path}`, {
    method,
    headers,
    credentials: 'include',
    body: body ? JSON.stringify(body) : undefined,
  });

  if (res.status === 401 && !retried) {
    try {
      const refreshRes = await fetch(`${API_URL}/auth/refresh`, {
        method: 'POST',
        credentials: 'include',
      });
      if (refreshRes.ok) {
        const data = await refreshRes.json();
        _accessToken = data.access_token;
        return request(method, path, body, true);
      }
    } catch {}
    _accessToken = null;
    if (_onUnauth) _onUnauth();
    throw new Error('Неверный логин или пароль');
  }

  if (!res.ok) {
    const err = await res.json().catch(() => ({ detail: res.statusText }));
    throw new Error(err.detail || 'Request failed');
  }

  if (res.status === 204) return null;
  return res.json();
}

export const authApi = {
  login: async (body) => {
    const form = new URLSearchParams();
    form.append('username', body.username);
    form.append('password', body.password);

    const res = await fetch(`${API_URL}/auth/login`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
      credentials: 'include',
      body: form.toString(),
    });

    if (!res.ok) {
      const err = await res.json().catch(() => ({ detail: res.statusText }));
      throw new Error(err.detail || 'Неверный логин или пароль');
    }
    return res.json();
  },
  logout: () => request('POST', '/auth/logout'),
  refresh: () => request('POST', '/auth/refresh'),
  me: () => request('GET', '/auth/me'),
  changePassword: (body) => request('PATCH', '/auth/change-password', body),
};

export const mapApi = {
  getDesks: () => request('GET', '/map/desks'),
  createDesk: (body) => request('POST', '/map/desks', body),
  updateDesk: (id, body) => request('PUT', `/map/desks/${id}`, body),
  updateDeskPosition: (id, body) => request('PATCH', `/map/desks/${id}/position`, body),
  deleteDesk: (id) => request('DELETE', `/map/desks/${id}`),
  getBg: () => request('GET', '/map/bg'),
  saveBg: (body) => request('POST', '/map/bg', body),
};

export const labelApi = {
  getAll: () => request('GET', '/map/labels'),
  create: (body) => request('POST', '/map/labels', body),
  updatePosition: (id, body) => request('PATCH', `/map/labels/${id}/position`, body),
  updateText: (id, text) => request('PATCH', `/map/labels/${id}/text`, { text }),
  updateSize: (id, body) => request('PUT', `/map/labels/${id}`, body),
  delete: (id) => request('DELETE', `/map/labels/${id}`),
};

export const feedbackApi = {
  submit: (body) => request('POST', '/feedback', body),
  getAll: (skip = 0, limit = 100) => request('GET', `/feedback?skip=${skip}&limit=${limit}`),
  markRead: (id) => request('PATCH', `/feedback/${id}/read`),
  delete: (id) => request('DELETE', `/feedback/${id}`),
};

export const departmentApi = {
  getAll: () => request('GET', '/map/departments'),
  create: (body) => request('POST', '/map/departments', body),
  update: (id, body) => request('PUT', `/map/departments/${id}`, body),
  delete: (id) => request('DELETE', `/map/departments/${id}`),
};

export const positionApi = {
  getAll: () => request('GET', '/map/positions'),
  create: (body) => request('POST', '/map/positions', body),
  update: (id, body) => request('PUT', `/map/positions/${id}`, body),
  delete: (id) => request('DELETE', `/map/positions/${id}`),
};

export const backupApi = {
  list: () => request('GET', '/backup'),
  create: () => request('POST', '/backup'),
  restore: (name) => request('POST', `/backup/restore/${encodeURIComponent(name)}`),
  delete: (name) => request('DELETE', `/backup/${encodeURIComponent(name)}`),
  download: async (name) => {
    const headers = {};
    if (_accessToken) headers['Authorization'] = `Bearer ${_accessToken}`;
    const res = await fetch(`${API_URL}/backup/download/${encodeURIComponent(name)}`, {
      credentials: 'include',
      headers,
    });
    if (!res.ok) throw new Error('Download failed');
    return res.blob();
  },
  import: async (file) => {
    const headers = {};
    if (_accessToken) headers['Authorization'] = `Bearer ${_accessToken}`;
    const form = new FormData();
    form.append('file', file);
    const res = await fetch(`${API_URL}/backup/import`, {
      method: 'POST',
      credentials: 'include',
      headers,
      body: form,
    });
    if (!res.ok) {
      const err = await res.json().catch(() => ({ detail: res.statusText }));
      throw new Error(err.detail || 'Import failed');
    }
    return res.json();
  },
};

export const printerApi = {
  getAll: () => request("GET", "/map/printers"),
  create: (body) => request("POST", "/map/printers", body),
  update: (id, body) => request("PUT", `/map/printers/${id}`, body),
  updatePosition: (id, body) => request("PATCH", `/map/printers/${id}/position`, body),
  delete: (id) => request("DELETE", `/map/printers/${id}`),
};