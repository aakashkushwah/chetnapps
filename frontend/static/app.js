const API = '';

function getToken() {
    return localStorage.getItem('token');
}

function getUser() {
    try { return JSON.parse(localStorage.getItem('user')); } catch { return null; }
}

function logout() {
    localStorage.removeItem('token');
    localStorage.removeItem('user');
    window.location.href = '/index.html';
}

async function fetchWithAuth(url, options = {}) {
    const token = getToken();
    if (!token) { window.location.href = '/index.html'; return; }

    const res = await fetch(API + url, {
        ...options,
        headers: {
            ...(options.headers || {}),
            'Authorization': `Bearer ${token}`,
        },
    });

    if (res.status === 401) {
        logout();
        return;
    }
    return res;
}

function requireAuth() {
    if (!getToken()) {
        window.location.href = '/index.html';
    }
}

function renderHeader(title) {
    const user = getUser();
    return `
        <header style="background:#1A3A6B;color:#fff;padding:0 2rem;display:flex;align-items:center;justify-content:space-between;height:56px;">
            <div style="display:flex;align-items:center;gap:1rem;">
                <a href="/dashboard.html" style="color:#fff;text-decoration:none;font-weight:700;font-size:1.1rem;">ChetnaApps</a>
                ${title ? `<span style="opacity:0.6;">/</span><span>${title}</span>` : ''}
            </div>
            <div style="display:flex;align-items:center;gap:1rem;font-size:0.9rem;">
                <span style="opacity:0.8;">${user ? user.username : ''}</span>
                <button onclick="logout()" style="background:rgba(255,255,255,0.15);border:none;color:#fff;padding:0.35rem 0.85rem;border-radius:4px;cursor:pointer;">Logout</button>
            </div>
        </header>`;
}
