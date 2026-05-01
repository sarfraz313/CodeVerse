<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<%-- Bootstrap & Icons --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=JetBrains+Mono:wght@400;600&display=swap">

<style>
  /* ── TOKENS ─────────────────────────────────────── */
  :root {
    --primary:        #4B49AC;
    --primary-light:  #eeeeff;
    --primary-dark:   #3836a0;
    --accent:         #7DA7FB;
    --success:        #22c55e;
    --warning:        #f59e0b;
    --danger:         #ef4444;
    --dark:           #0d0c1d;
    --sidebar-bg:     #0f0e1f;
    --sidebar-w:      252px;
    --header-h:       62px;
    --surface:        #ffffff;
    --surface2:       #f5f5fc;
    --border:         #e8e7f5;
    --text:           #1a1830;
    --text-muted:     #7c7a9a;
    --radius:         12px;
    --shadow:         0 2px 16px rgba(75,73,172,.08);
    --shadow-md:      0 6px 28px rgba(75,73,172,.14);
    --font:           'Plus Jakarta Sans', sans-serif;
    --mono:           'JetBrains Mono', monospace;
  }

  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  body {
    font-family: var(--font);
    background: var(--surface2);
    color: var(--text);
    min-height: 100vh;
  }

  /* ── HEADER ─────────────────────────────────────── */
  .cv-admin-header {
    position: fixed; top: 0; left: 0; right: 0; z-index: 200;
    height: var(--header-h);
    background: var(--dark);
    display: flex; align-items: center;
    justify-content: space-between;
    padding: 0 24px 0 0;
    box-shadow: 0 1px 0 rgba(255,255,255,.06), 0 4px 20px rgba(0,0,0,.3);
  }

  .cv-admin-header .brand {
    width: var(--sidebar-w);
    display: flex; align-items: center; gap: 10px;
    padding: 0 20px;
    font-size: 1.15rem; font-weight: 800;
    color: #fff; text-decoration: none;
    letter-spacing: -.3px;
    border-right: 1px solid rgba(255,255,255,.07);
    height: 100%;
    flex-shrink: 0;
  }
  .cv-admin-header .brand .logo-dot {
    width: 30px; height: 30px; border-radius: 8px;
    background: linear-gradient(135deg, var(--primary), var(--accent));
    display: flex; align-items: center; justify-content: center;
    font-size: .75rem; font-weight: 800; color: #fff;
    flex-shrink: 0;
  }
  .cv-admin-header .brand span { color: var(--accent); }

  .cv-admin-header .header-right {
    display: flex; align-items: center; gap: 16px; margin-left: auto;
  }

  .cv-admin-header .admin-badge {
    display: flex; align-items: center; gap: 10px;
    background: rgba(255,255,255,.07);
    border: 1px solid rgba(255,255,255,.1);
    border-radius: 40px; padding: 5px 14px 5px 5px;
    cursor: pointer;
  }
  .cv-admin-header .admin-badge .av {
    width: 32px; height: 32px; border-radius: 50%;
    background: linear-gradient(135deg, var(--primary), var(--accent));
    color: #fff; font-weight: 700; font-size: .78rem;
    display: flex; align-items: center; justify-content: center;
  }
  .cv-admin-header .admin-badge span {
    font-size: .83rem; font-weight: 600; color: rgba(255,255,255,.85);
  }

  /* ── SIDEBAR ─────────────────────────────────────── */
  .cv-admin-sidebar {
    position: fixed; top: var(--header-h); left: 0; bottom: 0;
    width: var(--sidebar-w);
    background: var(--sidebar-bg);
    border-right: 1px solid rgba(255,255,255,.05);
    padding: 20px 12px 24px;
    overflow-y: auto; z-index: 100;
    display: flex; flex-direction: column; gap: 2px;
  }
  .cv-admin-sidebar::-webkit-scrollbar { width: 4px; }
  .cv-admin-sidebar::-webkit-scrollbar-thumb { background: rgba(255,255,255,.1); border-radius: 4px; }

  .cv-admin-sidebar .sec-label {
    font-size: .65rem; font-weight: 700; letter-spacing: .14em;
    text-transform: uppercase; color: rgba(255,255,255,.28);
    padding: 0 10px; margin: 18px 0 6px;
  }
  .cv-admin-sidebar .sec-label:first-child { margin-top: 4px; }

  .cv-admin-sidebar .nav-item {
    display: flex; align-items: center; gap: 10px;
    padding: 9px 12px; border-radius: 8px;
    color: rgba(255,255,255,.5); text-decoration: none;
    font-size: .875rem; font-weight: 500;
    transition: all .16s ease;
    cursor: pointer; border: none; background: transparent;
    width: 100%;
  }
  .cv-admin-sidebar .nav-item:hover {
    background: rgba(255,255,255,.07);
    color: rgba(255,255,255,.9);
  }
  .cv-admin-sidebar .nav-item.active {
    background: rgba(75,73,172,.35);
    color: #fff;
    font-weight: 600;
  }
  .cv-admin-sidebar .nav-item .nav-icon {
    width: 20px; text-align: center;
    font-size: .95rem; flex-shrink: 0;
  }
  .cv-admin-sidebar .nav-item .nav-arrow {
    margin-left: auto; font-size: .7rem;
    transition: transform .2s;
    color: rgba(255,255,255,.3);
  }
  .cv-admin-sidebar .nav-item[aria-expanded="true"] .nav-arrow {
    transform: rotate(180deg);
  }

  .cv-admin-sidebar .sub-menu {
    padding-left: 8px; margin-top: 2px;
    display: flex; flex-direction: column; gap: 1px;
  }
  .cv-admin-sidebar .sub-link {
    display: flex; align-items: center; gap: 8px;
    padding: 7px 12px 7px 30px; border-radius: 7px;
    color: rgba(255,255,255,.38); text-decoration: none;
    font-size: .835rem; font-weight: 500;
    transition: all .16s ease;
    position: relative;
  }
  .cv-admin-sidebar .sub-link::before {
    content: '';
    position: absolute; left: 16px; top: 50%; transform: translateY(-50%);
    width: 5px; height: 5px; border-radius: 50%;
    background: rgba(255,255,255,.2);
    transition: background .16s;
  }
  .cv-admin-sidebar .sub-link:hover {
    color: rgba(255,255,255,.85);
    background: rgba(255,255,255,.05);
  }
  .cv-admin-sidebar .sub-link:hover::before { background: var(--accent); }
  .cv-admin-sidebar .sub-link.active {
    color: var(--accent); background: rgba(125,167,251,.1);
  }
  .cv-admin-sidebar .sub-link.active::before { background: var(--accent); }

  .cv-admin-sidebar .nav-divider {
    height: 1px; background: rgba(255,255,255,.06);
    margin: 10px 0;
  }

  .cv-admin-sidebar .nav-item.danger {
    color: rgba(239,68,68,.6);
  }
  .cv-admin-sidebar .nav-item.danger:hover {
    background: rgba(239,68,68,.1);
    color: #ef4444;
  }

  /* ── MAIN CONTENT ────────────────────────────────── */
  .main-content {
    margin-left: var(--sidebar-w);
    margin-top: var(--header-h);
    padding: 30px 28px 80px;
    min-height: calc(100vh - var(--header-h));
  }

  /* ── PAGE TITLES ─────────────────────────────────── */
  .page-title {
    font-size: 1.55rem; font-weight: 800;
    color: var(--text); margin-bottom: 4px; letter-spacing: -.3px;
  }
  .page-subtitle {
    font-size: .875rem; color: var(--text-muted); margin-bottom: 28px;
  }

  /* ── CARDS ───────────────────────────────────────── */
  .card {
    background: var(--surface);
    border: 1px solid var(--border) !important;
    border-radius: var(--radius) !important;
    box-shadow: var(--shadow);
  }
  .card-header {
    background: var(--surface) !important;
    border-bottom: 1px solid var(--border) !important;
    padding: 16px 20px !important;
    border-radius: var(--radius) var(--radius) 0 0 !important;
  }

  /* ── TABLES ──────────────────────────────────────── */
  .table {
    font-size: .875rem; margin-bottom: 0;
  }
  .table thead th {
    background: #fafafa;
    color: var(--text-muted);
    font-size: .72rem; font-weight: 700;
    text-transform: uppercase; letter-spacing: .08em;
    border-bottom: 1px solid var(--border) !important;
    padding: 12px 16px;
    white-space: nowrap;
  }
  .table tbody td {
    padding: 13px 16px;
    border-bottom: 1px solid var(--border) !important;
    vertical-align: middle;
    color: var(--text);
  }
  .table tbody tr:last-child td { border-bottom: none !important; }
  .table tbody tr:hover td { background: var(--surface2); }
  .table-bordered { border: 1px solid var(--border) !important; }
  .table-bordered td, .table-bordered th { border: 1px solid var(--border) !important; }

  /* ── BUTTONS ─────────────────────────────────────── */
  .btn {
    font-family: var(--font);
    font-weight: 600; font-size: .83rem;
    border-radius: 8px; border: none;
    padding: 8px 16px;
    transition: all .18s ease;
    display: inline-flex; align-items: center; gap: 6px;
  }
  .btn:hover { transform: translateY(-1px); box-shadow: var(--shadow); }
  .btn:active { transform: translateY(0); }

  .btn-primary   { background: var(--primary) !important; color: #fff !important; border: none !important; }
  .btn-primary:hover { background: var(--primary-dark) !important; }
  .btn-success   { background: var(--success) !important; color: #fff !important; border: none !important; }
  .btn-warning   { background: var(--warning) !important; color: #fff !important; border: none !important; }
  .btn-danger    { background: var(--danger)  !important; color: #fff !important; border: none !important; }
  .btn-info      { background: var(--accent)  !important; color: #fff !important; border: none !important; }
  .btn-secondary { background: #e5e7eb !important; color: var(--text) !important; border: none !important; }

  .btn-sm { padding: 5px 11px !important; font-size: .78rem !important; }

  /* ── FORM CONTROLS ───────────────────────────────── */
  .form-label {
    font-size: .83rem; font-weight: 600;
    color: var(--text); margin-bottom: 5px;
  }
  .form-control, .form-select {
    font-family: var(--font);
    font-size: .875rem;
    border: 1.5px solid var(--border);
    border-radius: 8px; padding: 9px 13px;
    background: var(--surface); color: var(--text);
    transition: border-color .18s, box-shadow .18s;
  }
  .form-control:focus, .form-select:focus {
    outline: none;
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(75,73,172,.12);
  }
  .form-control::placeholder { color: var(--text-muted); }

  /* ── BADGES ──────────────────────────────────────── */
  .badge {
    font-family: var(--font); font-weight: 600;
    font-size: .72rem; border-radius: 20px;
    padding: 4px 10px;
  }
  .bg-success { background: #dcfce7 !important; color: #16a34a !important; }
  .bg-danger  { background: #fee2e2 !important; color: #dc2626 !important; }
  .bg-warning { background: #fef3c7 !important; color: #92400e !important; }
  .bg-info    { background: #dbeafe !important; color: #1d4ed8 !important; }
  .bg-secondary { background: #f3f4f6 !important; color: #6b7280 !important; }
  .bg-primary { background: var(--primary-light) !important; color: var(--primary) !important; }

  /* ── ALERTS ──────────────────────────────────────── */
  .alert {
    font-size: .875rem; border-radius: 10px;
    border: none; padding: 12px 16px;
    font-weight: 500;
  }
  .alert-success { background: #dcfce7; color: #15803d; border-left: 4px solid #22c55e; }
  .alert-danger  { background: #fee2e2; color: #b91c1c; border-left: 4px solid #ef4444; }
  .alert-info    { background: var(--primary-light); color: var(--primary-dark); border-left: 4px solid var(--primary); }
  .alert-warning { background: #fef3c7; color: #92400e; border-left: 4px solid #f59e0b; }

  /* ── FOOTER ──────────────────────────────────────── */
  .cv-admin-footer {
    background: var(--surface);
    border-top: 1px solid var(--border);
    padding: 16px 28px;
    font-size: .8rem;
    color: var(--text-muted);
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-left: var(--sidebar-w);
  }

  /* ── UTILITIES ───────────────────────────────────── */
  .text-muted { color: var(--text-muted) !important; }
  .fw-bold { font-weight: 700 !important; }
  hr { border-color: var(--border); opacity: 1; }

  /* ── SCROLLBAR ───────────────────────────────────── */
  ::-webkit-scrollbar { width: 6px; height: 6px; }
  ::-webkit-scrollbar-track { background: transparent; }
  ::-webkit-scrollbar-thumb { background: var(--border); border-radius: 4px; }
  ::-webkit-scrollbar-thumb:hover { background: #c4c2dc; }

  /* ── RESPONSIVE ──────────────────────────────────── */
  @media (max-width: 991px) {
    .cv-admin-sidebar { transform: translateX(-100%); }
    .main-content, .cv-admin-footer { margin-left: 0; }
  }
</style>
