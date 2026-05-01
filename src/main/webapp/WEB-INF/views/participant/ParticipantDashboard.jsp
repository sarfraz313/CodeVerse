<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Dashboard — CodeVerse</title>
  <jsp:include page="ParticipantHeader.jsp"/>
</head>
<body>

<jsp:include page="ParticipantLeftSidebar.jsp">
  <jsp:param name="active" value="dashboard"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">
    Welcome back, <c:out value="${sessionScope.user.firstName != null ? sessionScope.user.firstName : 'Participant'}"/> 👋
  </h1>
  <p class="page-subtitle">Here's what's happening in your CodeVerse journey.</p>

  <!-- Stats -->
  <div class="stats-grid">
    <div class="stat-card">
      <div class="stat-icon">🏆</div>
      <div class="stat-val">${totalJoined != null ? totalJoined : 0}</div>
      <div class="stat-lbl">Hackathons Joined</div>
    </div>
    <div class="stat-card">
      <div class="stat-icon">📤</div>
      <div class="stat-val">${totalSubmissions != null ? totalSubmissions : 0}</div>
      <div class="stat-lbl">Submissions Made</div>
    </div>
    <div class="stat-card">
      <div class="stat-icon">👥</div>
      <div class="stat-val">${teamCount != null ? teamCount : 0}</div>
      <div class="stat-lbl">Team Members</div>
    </div>
    <div class="stat-card">
      <div class="stat-icon">🎯</div>
      <div class="stat-val">${bestRank != null ? '#' += bestRank : '—'}</div>
      <div class="stat-lbl">Best Rank</div>
    </div>
  </div>

  <!-- Quick Actions -->
  <div class="cv-card">
    <div class="cv-card-title">Quick Actions</div>
    <div style="display:flex;flex-wrap:wrap;gap:10px;">
      <a href="${pageContext.request.contextPath}/participant/home"        class="cv-btn cv-btn-primary">🔍 Browse Hackathons</a>
      <a href="${pageContext.request.contextPath}/participant/myhackathon" class="cv-btn cv-btn-outline">🏅 My Hackathons</a>
      <a href="${pageContext.request.contextPath}/participant/submission"  class="cv-btn cv-btn-outline">📤 My Submission</a>
      <a href="${pageContext.request.contextPath}/participant/leaderboard" class="cv-btn cv-btn-outline">📊 Leaderboard</a>
      <a href="${pageContext.request.contextPath}/participant/team"        class="cv-btn cv-btn-outline">👥 My Team</a>
      <a href="${pageContext.request.contextPath}/participant/ParticipantProfile" class="cv-btn cv-btn-outline">⚙️ Profile</a>
    </div>
  </div>

  <!-- Recent hackathons preview -->
  <c:if test="${not empty recentHackathons}">
    <div class="cv-card">
      <div class="cv-card-title">Recently Joined</div>
      <div class="cv-table-wrap">
        <table class="cv-table">
          <thead>
            <tr><th>#</th><th>Hackathon</th><th>Joined Date</th><th>Action</th></tr>
          </thead>
          <tbody>
            <c:forEach items="${recentHackathons}" var="rh" varStatus="s">
              <tr>
                <td>${s.count}</td>
                <td><strong>${rh.hackathonId}</strong></td>
                <td>${rh.joinedDate}</td>
                <td>
                  <a href="${pageContext.request.contextPath}/participant/hackathon/detail?id=${rh.hackathonId}"
                     class="cv-btn cv-btn-primary cv-btn-sm">View</a>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </c:if>

</main>

<jsp:include page="ParticipantFooter.jsp"/>
</body>
</html>
