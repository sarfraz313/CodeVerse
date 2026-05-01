<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Leaderboard — CodeVerse</title>
  <jsp:include page="ParticipantHeader.jsp"/>
</head>
<body>

<jsp:include page="ParticipantLeftSidebar.jsp">
  <jsp:param name="active" value="leaderboard"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">Leaderboard</h1>
  <p class="page-subtitle">See where you stand against other participants.</p>

  <!-- Filter by hackathon -->
  <div class="cv-card" style="padding:16px 24px;">
    <form method="get" action="${pageContext.request.contextPath}/participant/leaderboard"
          style="display:flex;align-items:center;gap:12px;flex-wrap:wrap;">
      <label style="font-weight:600;font-size:.875rem;">Hackathon:</label>
      <select name="hackathonId" style="padding:8px 12px;border:1.5px solid var(--border);border-radius:8px;font-size:.875rem;">
        <option value="">— All —</option>
        <c:forEach items="${hackathonList}" var="hk">
          <option value="${hk.hackathonId}"
            <c:if test="${hk.hackathonId == selectedHackathonId}">selected</c:if>>
            ${hk.title}
          </option>
        </c:forEach>
      </select>
      <button type="submit" class="cv-btn cv-btn-primary cv-btn-sm">Filter</button>
    </form>
  </div>

  <!-- Top 3 podium -->
  <c:if test="${not empty leaderboard && leaderboard.size() >= 3}">
    <div style="display:flex;justify-content:center;align-items:flex-end;gap:16px;margin:32px 0 40px;">

      <!-- 2nd -->
      <div style="text-align:center;">
        <div style="font-size:2rem;">🥈</div>
        <div style="background:var(--surface);border:1px solid var(--border);border-radius:12px;
                    padding:16px 20px;min-width:120px;box-shadow:var(--shadow);">
          <div style="font-family:'Space Grotesk',sans-serif;font-weight:700;color:#94a3b8;font-size:1.5rem;">#2</div>
          <div style="font-weight:600;margin-top:4px;font-size:.875rem;">${leaderboard[1].participantName}</div>
          <div style="color:var(--primary);font-weight:700;">${leaderboard[1].score}</div>
        </div>
        <div style="height:60px;width:4px;background:#94a3b8;margin:0 auto;border-radius:4px;"></div>
      </div>

      <!-- 1st -->
      <div style="text-align:center;">
        <div style="font-size:2.5rem;">🥇</div>
        <div style="background:linear-gradient(135deg,var(--primary),var(--accent));color:#fff;
                    border-radius:14px;padding:20px 24px;min-width:140px;box-shadow:var(--shadow-md);">
          <div style="font-family:'Space Grotesk',sans-serif;font-weight:800;font-size:2rem;">#1</div>
          <div style="font-weight:700;margin-top:4px;">${leaderboard[0].participantName}</div>
          <div style="font-size:1.1rem;font-weight:800;">${leaderboard[0].score}</div>
        </div>
        <div style="height:90px;width:4px;background:var(--primary);margin:0 auto;border-radius:4px;"></div>
      </div>

      <!-- 3rd -->
      <div style="text-align:center;">
        <div style="font-size:2rem;">🥉</div>
        <div style="background:var(--surface);border:1px solid var(--border);border-radius:12px;
                    padding:16px 20px;min-width:120px;box-shadow:var(--shadow);">
          <div style="font-family:'Space Grotesk',sans-serif;font-weight:700;color:#b45309;font-size:1.5rem;">#3</div>
          <div style="font-weight:600;margin-top:4px;font-size:.875rem;">${leaderboard[2].participantName}</div>
          <div style="color:var(--primary);font-weight:700;">${leaderboard[2].score}</div>
        </div>
        <div style="height:40px;width:4px;background:#b45309;margin:0 auto;border-radius:4px;"></div>
      </div>

    </div>
  </c:if>

  <!-- Full Table -->
  <div class="cv-card">
    <c:choose>
      <c:when test="${empty leaderboard}">
        <div class="empty-state">
          <div class="empty-icon">📊</div>
          <p>No scores yet. Submissions are being evaluated.</p>
        </div>
      </c:when>
      <c:otherwise>
        <div class="cv-table-wrap">
          <table class="cv-table">
            <thead>
              <tr><th>Rank</th><th>Participant</th><th>Hackathon</th><th>Score</th><th>Submitted At</th></tr>
            </thead>
            <tbody>
              <c:forEach items="${leaderboard}" var="lb" varStatus="s">
                <tr class="${s.index == 0 ? 'lb-row-1' : s.index == 1 ? 'lb-row-2' : s.index == 2 ? 'lb-row-3' : ''}
                           ${lb.participantId == sessionScope.user.userId ? 'table-info' : ''}">
                  <td>
                    <span class="lb-rank ${s.index == 0 ? 'gold' : s.index == 1 ? 'silver' : s.index == 2 ? 'bronze' : ''}">
                      ${s.index == 0 ? '🥇' : s.index == 1 ? '🥈' : s.index == 2 ? '🥉' : '#' += s.count}
                    </span>
                  </td>
                  <td>
                    <strong>${lb.participantName}</strong>
                    <c:if test="${lb.participantId == sessionScope.user.userId}">
                      <span style="background:var(--primary-light);color:var(--primary);padding:2px 7px;border-radius:20px;font-size:.7rem;margin-left:6px;">You</span>
                    </c:if>
                  </td>
                  <td>${lb.hackathonTitle != null ? lb.hackathonTitle : '#' += lb.hackathonId}</td>
                  <td><span class="lb-score">${lb.score}</span></td>
                  <td style="color:var(--text-muted);font-size:.8rem;">${lb.submittedAt}</td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:otherwise>
    </c:choose>
  </div>

</main>

<jsp:include page="ParticipantFooter.jsp"/>
</body>
</html>
