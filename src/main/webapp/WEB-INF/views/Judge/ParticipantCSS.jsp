<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
  @import url('https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;600;700&family=DM+Sans:wght@300;400;500&display=swap');

  :root {
    --primary:       #6c47ff;
    --primary-light: #ede9ff;
    --primary-dark:  #4b2ecc;
    --accent:        #00d4a1;
    --danger:        #ff4d6d;
    --warning:       #ffb703;
    --dark:          #0f0e17;
    --surface:       #ffffff;
    --surface2:      #f7f6ff;
    --border:        #e4e1f7;
    --text:          #1a1825;
    --text-muted:    #7c7a8e;
    --sidebar-w:     260px;
    --header-h:      64px;
    --radius:        14px;
    --shadow:        0 4px 24px rgba(108,71,255,.10);
    --shadow-md:     0 8px 32px rgba(108,71,255,.16);
  }

  *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

  body {
    font-family: 'DM Sans', sans-serif;
    background: var(--surface2);
    color: var(--text);
    min-height: 100vh;
  }

  /* ── HEADER ─────────────────────────────────────── */
  .cv-header {
    position: fixed; top: 0; left: 0; right: 0; z-index: 100;
    height: var(--header-h);
    background: var(--dark);
    display: flex; align-items: center; justify-content: space-between;
    padding: 0 28px;
    box-shadow: 0 2px 16px rgba(0,0,0,.25);
  }
  .cv-header .brand {
    font-family: 'Space Grotesk', sans-serif;
    font-weight: 700; font-size: 1.25rem; color: #fff;
    text-decoration: none; letter-spacing: -.3px;
  }
  .cv-header .brand span { color: var(--accent); }
  .cv-header .top-actions { display: flex; align-items: center; gap: 12px; }
  .cv-header .user-badge {
    display: flex; align-items: center; gap: 8px;
    background: rgba(255,255,255,.08);
    border-radius: 40px; padding: 6px 14px 6px 8px;
    font-size: .85rem; color: rgba(255,255,255,.85);
  }
  .cv-header .user-badge .avatar {
    width: 30px; height: 30px; border-radius: 50%;
    background: var(--primary); color: #fff;
    display: flex; align-items: center; justify-content: center;
    font-weight: 700; font-size: .75rem;
  }

  /* ── SIDEBAR ─────────────────────────────────────── */
  .cv-sidebar {
    position: fixed; top: var(--header-h); left: 0; bottom: 0;
    width: var(--sidebar-w);
    background: var(--surface);
    border-right: 1px solid var(--border);
    padding: 24px 16px;
    overflow-y: auto;
    z-index: 90;
  }
  .cv-sidebar .section-label {
    font-size: .68rem; font-weight: 700; letter-spacing: .12em;
    text-transform: uppercase; color: var(--text-muted);
    padding: 0 10px; margin: 20px 0 6px;
  }
  .cv-sidebar .nav-link {
    display: flex; align-items: center; gap: 10px;
    padding: 10px 12px; border-radius: 10px;
    color: var(--text-muted); text-decoration: none;
    font-size: .9rem; font-weight: 500;
    transition: all .18s ease;
    margin-bottom: 2px;
  }
  .cv-sidebar .nav-link:hover,
  .cv-sidebar .nav-link.active {
    background: var(--primary-light); color: var(--primary);
  }
  .cv-sidebar .nav-link.danger { color: var(--danger); }
  .cv-sidebar .nav-link.danger:hover { background: #fff0f3; }
  .cv-sidebar .nav-link svg { flex-shrink: 0; }

  /* ── MAIN CONTENT ────────────────────────────────── */
  .cv-main {
    margin-left: var(--sidebar-w);
    margin-top: var(--header-h);
    padding: 32px 32px 80px;
    min-height: calc(100vh - var(--header-h));
  }

  /* ── PAGE TITLE ──────────────────────────────────── */
  .page-title {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 1.6rem; font-weight: 700; color: var(--text);
    margin-bottom: 4px;
  }
  .page-subtitle { font-size: .9rem; color: var(--text-muted); margin-bottom: 28px; }

  /* ── CARDS ───────────────────────────────────────── */
  .cv-card {
    background: var(--surface); border-radius: var(--radius);
    border: 1px solid var(--border);
    box-shadow: var(--shadow); padding: 24px;
    margin-bottom: 24px;
  }
  .cv-card-title {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 1.05rem; font-weight: 700; margin-bottom: 16px;
  }

  /* ── HACKATHON CARD ──────────────────────────────── */
  .hack-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
    gap: 20px;
  }
  .hack-card {
    background: var(--surface); border-radius: var(--radius);
    border: 1px solid var(--border); box-shadow: var(--shadow);
    padding: 22px; position: relative; overflow: hidden;
    transition: transform .2s, box-shadow .2s;
  }
  .hack-card:hover { transform: translateY(-3px); box-shadow: var(--shadow-md); }
  .hack-card::before {
    content: ''; position: absolute; top: 0; left: 0; right: 0; height: 4px;
    background: linear-gradient(90deg, var(--primary), var(--accent));
  }
  .hack-card .badge {
    display: inline-block; padding: 3px 10px; border-radius: 20px;
    font-size: .72rem; font-weight: 600; text-transform: uppercase;
    letter-spacing: .06em; margin-bottom: 10px;
  }
  .badge-active   { background: #d1fae5; color: #065f46; }
  .badge-upcoming { background: #dbeafe; color: #1e40af; }
  .badge-closed   { background: #f3f4f6; color: #6b7280; }
  .hack-card h3 {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 1.05rem; font-weight: 700; margin-bottom: 6px;
  }
  .hack-card p { font-size: .85rem; color: var(--text-muted); line-height: 1.5; margin-bottom: 14px; }
  .hack-meta { display: flex; gap: 14px; flex-wrap: wrap; margin-bottom: 16px; }
  .hack-meta span { font-size: .78rem; color: var(--text-muted); display: flex; align-items: center; gap: 4px; }
  .hack-card .cv-btn { width: 100%; text-align: center; }

  /* ── BUTTONS ─────────────────────────────────────── */
  .cv-btn {
    display: inline-flex; align-items: center; justify-content: center; gap: 6px;
    padding: 9px 18px; border-radius: 8px; font-size: .875rem;
    font-weight: 600; cursor: pointer; border: none;
    text-decoration: none; transition: all .18s ease;
  }
  .cv-btn-primary   { background: var(--primary); color: #fff; }
  .cv-btn-primary:hover { background: var(--primary-dark); }
  .cv-btn-accent    { background: var(--accent); color: var(--dark); }
  .cv-btn-accent:hover { filter: brightness(.92); }
  .cv-btn-outline   { background: transparent; border: 1.5px solid var(--border); color: var(--text); }
  .cv-btn-outline:hover { border-color: var(--primary); color: var(--primary); background: var(--primary-light); }
  .cv-btn-danger    { background: var(--danger); color: #fff; }
  .cv-btn-sm        { padding: 6px 13px; font-size: .8rem; }

  /* ── TABLE ───────────────────────────────────────── */
  .cv-table-wrap { overflow-x: auto; }
  .cv-table { width: 100%; border-collapse: collapse; font-size: .875rem; }
  .cv-table thead th {
    background: var(--dark); color: #fff;
    padding: 12px 16px; text-align: left;
    font-family: 'Space Grotesk', sans-serif; font-weight: 600; font-size: .8rem;
    letter-spacing: .06em; text-transform: uppercase;
  }
  .cv-table thead th:first-child { border-radius: 8px 0 0 0; }
  .cv-table thead th:last-child  { border-radius: 0 8px 0 0; }
  .cv-table tbody td { padding: 13px 16px; border-bottom: 1px solid var(--border); }
  .cv-table tbody tr:last-child td { border-bottom: none; }
  .cv-table tbody tr:hover td { background: var(--surface2); }

  /* ── STATS ───────────────────────────────────────── */
  .stats-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(180px,1fr)); gap: 16px; margin-bottom: 28px; }
  .stat-card {
    background: var(--surface); border-radius: var(--radius);
    border: 1px solid var(--border); padding: 20px;
    display: flex; flex-direction: column; gap: 6px;
  }
  .stat-card .stat-icon {
    width: 38px; height: 38px; border-radius: 10px;
    background: var(--primary-light); color: var(--primary);
    display: flex; align-items: center; justify-content: center;
    font-size: 1.1rem; margin-bottom: 4px;
  }
  .stat-card .stat-val {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 1.7rem; font-weight: 700;
  }
  .stat-card .stat-lbl { font-size: .8rem; color: var(--text-muted); }

  /* ── FORM ────────────────────────────────────────── */
  .cv-form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
  .cv-form-group { display: flex; flex-direction: column; gap: 6px; }
  .cv-form-group.full { grid-column: 1 / -1; }
  .cv-form-group label { font-size: .83rem; font-weight: 600; color: var(--text); }
  .cv-form-group input,
  .cv-form-group select,
  .cv-form-group textarea {
    padding: 10px 13px; border: 1.5px solid var(--border);
    border-radius: 8px; font-size: .9rem; font-family: inherit;
    background: var(--surface); color: var(--text);
    transition: border-color .18s;
    width: 100%;
  }
  .cv-form-group input:focus,
  .cv-form-group select:focus,
  .cv-form-group textarea:focus {
    outline: none; border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(108,71,255,.12);
  }
  .cv-form-group input[readonly] { background: var(--surface2); color: var(--text-muted); }

  /* ── ALERTS ──────────────────────────────────────── */
  .cv-alert { padding: 12px 16px; border-radius: 8px; margin-bottom: 18px; font-size: .875rem; font-weight: 500; }
  .cv-alert-success { background: #d1fae5; color: #065f46; border-left: 4px solid #10b981; }
  .cv-alert-error   { background: #ffe4e8; color: #9b1c31; border-left: 4px solid var(--danger); }
  .cv-alert-info    { background: var(--primary-light); color: var(--primary-dark); border-left: 4px solid var(--primary); }

  /* ── EMPTY STATE ─────────────────────────────────── */
  .empty-state {
    text-align: center; padding: 60px 20px; color: var(--text-muted);
  }
  .empty-state .empty-icon { font-size: 3rem; margin-bottom: 12px; }
  .empty-state p { font-size: 1rem; }

  /* ── LEADERBOARD ─────────────────────────────────── */
  .lb-rank { font-family: 'Space Grotesk', sans-serif; font-weight: 700; font-size: 1rem; }
  .lb-rank.gold   { color: #f59e0b; }
  .lb-rank.silver { color: #94a3b8; }
  .lb-rank.bronze { color: #b45309; }
  .lb-score { font-family: 'Space Grotesk', sans-serif; font-weight: 700; color: var(--primary); }
  .lb-row-1 td { background: #fffbeb !important; }
  .lb-row-2 td { background: #f8fafc !important; }
  .lb-row-3 td { background: #fdf6ee !important; }

  /* ── TEAM CARD ───────────────────────────────────── */
  .team-member {
    display: flex; align-items: center; gap: 12px;
    padding: 12px 0; border-bottom: 1px solid var(--border);
  }
  .team-member:last-child { border-bottom: none; }
  .team-member .avatar {
    width: 40px; height: 40px; border-radius: 50%;
    background: var(--primary); color: #fff;
    display: flex; align-items: center; justify-content: center;
    font-weight: 700; font-size: .9rem; flex-shrink: 0;
  }
  .team-member .info { flex: 1; }
  .team-member .info strong { display: block; font-size: .9rem; }
  .team-member .info span { font-size: .78rem; color: var(--text-muted); }

  /* ── FOOTER ──────────────────────────────────────── */
  .cv-footer {
    background: var(--dark); color: rgba(255,255,255,.5);
    text-align: center; padding: 18px;
    font-size: .8rem; margin-left: var(--sidebar-w);
  }

  /* ── RESPONSIVE ──────────────────────────────────── */
  @media (max-width: 768px) {
    .cv-sidebar { transform: translateX(-100%); }
    .cv-main, .cv-footer { margin-left: 0; }
    .cv-form-grid { grid-template-columns: 1fr; }
    .cv-form-group.full { grid-column: 1; }
  }
</style>
