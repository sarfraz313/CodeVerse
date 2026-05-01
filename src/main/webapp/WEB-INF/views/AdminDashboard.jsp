<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard — CodeVerse</title>
    <jsp:include page="AdminCSS.jsp"/>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 32px;
        }
        .stat-card {
            background: #fff;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            display: flex;
            align-items: center;
            gap: 18px;
            border: 1px solid #f0f0f0;
        }
        .stat-icon {
            width: 56px; height: 56px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 24px;
            flex-shrink: 0;
        }
        .icon-purple { background: #f0efff; }
        .icon-blue   { background: #eff6ff; }
        .icon-green  { background: #f0fdf4; }
        .icon-orange { background: #fff7ed; }

        .stat-info { flex: 1; }
        .stat-val {
            font-size: 2rem;
            font-weight: 700;
            color: #1a1a2e;
            line-height: 1;
            margin-bottom: 4px;
        }
        .stat-lbl { font-size: 0.85rem; color: #6b7280; font-weight: 500; }

        .charts-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 32px;
        }
        .chart-card {
            background: #fff;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            border: 1px solid #f0f0f0;
        }
        .chart-title {
            font-size: 1rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .chart-wrap {
            position: relative;
            height: 240px;
        }

        .quick-actions {
            background: #fff;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            border: 1px solid #f0f0f0;
            margin-bottom: 32px;
        }
        .quick-actions h3 {
            font-size: 1rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 16px;
        }
        .actions-row {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }
        .action-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 18px;
            border-radius: 10px;
            font-size: 0.88rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s;
        }
        .action-btn-primary { background: #4B49AC; color: #fff; }
        .action-btn-primary:hover { background: #3836a0; color: #fff; transform: translateY(-1px); }
        .action-btn-outline { background: #f0efff; color: #4B49AC; }
        .action-btn-outline:hover { background: #e4e3ff; color: #4B49AC; transform: translateY(-1px); }

        .badge-ongoing   { background: #dcfce7; color: #16a34a; padding: 3px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .badge-upcoming  { background: #dbeafe; color: #2563eb; padding: 3px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .badge-completed { background: #f3f4f6; color: #6b7280; padding: 3px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }

        .summary-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
            margin-top: 16px;
        }
        .summary-item {
            text-align: center;
            padding: 14px;
            border-radius: 12px;
            background: #f9fafb;
        }
        .summary-item .num { font-size: 1.5rem; font-weight: 700; color: #1a1a2e; }
        .summary-item .lbl { font-size: 0.78rem; color: #6b7280; margin-top: 2px; }

        @media (max-width: 900px) {
            .stats-grid { grid-template-columns: 1fr 1fr; }
            .charts-grid { grid-template-columns: 1fr; }
        }
        @media (max-width: 600px) {
            .stats-grid { grid-template-columns: 1fr; }
            .summary-row { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<jsp:include page="AdminHeader.jsp"/>
<jsp:include page="AdminLeftSidebar.jsp"/>

<div class="main-content">

    <h2 class="page-title">Admin Dashboard</h2>
    <p class="page-subtitle">Welcome back! Here's what's happening on CodeVerse today.</p>

    <%-- ===== STAT CARDS ===== --%>
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon icon-purple">👥</div>
            <div class="stat-info">
                <div class="stat-val">${totalUsers}</div>
                <div class="stat-lbl">Total Users</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-blue">🏆</div>
            <div class="stat-info">
                <div class="stat-val">${totalHackathons}</div>
                <div class="stat-lbl">Total Hackathons</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-green">🎯</div>
            <div class="stat-info">
                <div class="stat-val">${totalParticipants}</div>
                <div class="stat-lbl">Active Participants</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-orange">⚖️</div>
            <div class="stat-info">
                <div class="stat-val">${totalJudges}</div>
                <div class="stat-lbl">Total Judges</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-blue">🟢</div>
            <div class="stat-info">
                <div class="stat-val">${ongoingHackathons}</div>
                <div class="stat-lbl">Ongoing Hackathons</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon icon-purple">📅</div>
            <div class="stat-info">
                <div class="stat-val">${upcomingHackathons}</div>
                <div class="stat-lbl">Upcoming Hackathons</div>
            </div>
        </div>
    </div>

    <%-- ===== CHARTS ===== --%>
    <div class="charts-grid">

        <%-- Users by Role — Doughnut --%>
        <div class="chart-card">
            <div class="chart-title">👥 Users by Role</div>
            <div class="chart-wrap">
                <canvas id="usersChart"></canvas>
            </div>
            <div class="summary-row">
                <div class="summary-item">
                    <div class="num">${totalAdmins}</div>
                    <div class="lbl">Admins</div>
                </div>
                <div class="summary-item">
                    <div class="num">${totalJudges}</div>
                    <div class="lbl">Judges</div>
                </div>
                <div class="summary-item">
                    <div class="num">${totalMembers}</div>
                    <div class="lbl">Participants</div>
                </div>
            </div>
        </div>

        <%-- Hackathons by Status — Bar --%>
        <div class="chart-card">
            <div class="chart-title">🏆 Hackathons by Status</div>
            <div class="chart-wrap">
                <canvas id="hackathonChart"></canvas>
            </div>
            <div class="summary-row">
                <div class="summary-item">
                    <div class="num">${ongoingHackathons}</div>
                    <div class="lbl">Ongoing</div>
                </div>
                <div class="summary-item">
                    <div class="num">${upcomingHackathons}</div>
                    <div class="lbl">Upcoming</div>
                </div>
                <div class="summary-item">
                    <div class="num">${completedHackathons}</div>
                    <div class="lbl">Completed</div>
                </div>
            </div>
        </div>

    </div>

    <%-- ===== QUICK ACTIONS ===== --%>
    <div class="quick-actions">
        <h3>⚡ Quick Actions</h3>
        <div class="actions-row">
            <a href="NewHackathon"   class="action-btn action-btn-primary">➕ New Hackathon</a>
            <a href="ListHackathon"  class="action-btn action-btn-outline">🏆 List Hackathons</a>
            <a href="ListUser"       class="action-btn action-btn-outline">👥 Manage Users</a>
            <a href="NewCategory"    class="action-btn action-btn-outline">📁 New Category</a>
            <a href="listCategory"   class="action-btn action-btn-outline">📋 List Categories</a>
        </div>
    </div>

    <jsp:include page="AdminFooter.jsp"/>
</div>

<script>
    // ===== Users by Role — Doughnut =====
    new Chart(document.getElementById('usersChart'), {
        type: 'doughnut',
        data: {
            labels: ['Admins', 'Judges', 'Participants'],
            datasets: [{
                data: [${totalAdmins}, ${totalJudges}, ${totalMembers}],
                backgroundColor: ['#4B49AC', '#7DA7FB', '#34d399'],
                borderWidth: 0,
                hoverOffset: 6
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            cutout: '68%',
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: { padding: 16, font: { size: 12 } }
                }
            }
        }
    });

    // ===== Hackathons by Status — Bar =====
    new Chart(document.getElementById('hackathonChart'), {
        type: 'bar',
        data: {
            labels: ['Ongoing', 'Upcoming', 'Completed'],
            datasets: [{
                label: 'Hackathons',
                data: [${ongoingHackathons}, ${upcomingHackathons}, ${completedHackathons}],
                backgroundColor: ['#34d399', '#7DA7FB', '#d1d5db'],
                borderRadius: 8,
                borderSkipped: false
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: { stepSize: 1 },
                    grid: { color: '#f3f4f6' }
                },
                x: {
                    grid: { display: false }
                }
            }
        }
    });
</script>

</body>
</html>
