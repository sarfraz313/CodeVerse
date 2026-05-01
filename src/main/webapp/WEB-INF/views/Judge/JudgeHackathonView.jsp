<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Hackathons — CodeVerse</title>
  <jsp:include page="JudgeHeader.jsp"/>
</head>
<body>

<jsp:include page="JudgeLeftSidebar.jsp">
  <jsp:param name="active" value="hackathons"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">My Assigned Hackathons</h1>
  <p class="page-subtitle">Hackathons you are assigned to judge.</p>

  <c:choose>
    <c:when test="${empty hackathons}">
      <div class="cv-card">
        <div class="empty-state">
          <div class="empty-icon">🏅</div>
          <p>You have not been assigned to any hackathons yet.</p>
        </div>
      </div>
    </c:when>
    <c:otherwise>
      <div class="hack-grid">
        <c:forEach items="${hackathons}" var="h">
          <div class="hack-card">

            <%-- Status Badge --%>
            <c:choose>
              <c:when test="${h.status == 'ONGOING'}">
                <span class="badge badge-active">🟢 Ongoing</span>
              </c:when>
              <c:when test="${h.status == 'UPCOMING'}">
                <span class="badge badge-upcoming">🔵 Upcoming</span>
              </c:when>
              <c:otherwise>
                <span class="badge badge-closed">⚫ Completed</span>
              </c:otherwise>
            </c:choose>

            <%-- Category --%>
            <c:if test="${not empty h.category}">
              <span style="background:#f0efff;color:#4B49AC;padding:3px 10px;
                           border-radius:20px;font-size:11px;font-weight:600;
                           margin-left:6px;">${h.category}</span>
            </c:if>

            <h3 style="margin:12px 0 6px;">${h.title}</h3>

            <p style="color:var(--text-muted);font-size:.875rem;line-height:1.5;margin:0 0 14px;">
              <c:choose>
                <c:when test="${not empty h.description}">${h.description}</c:when>
                <c:otherwise>No description provided.</c:otherwise>
              </c:choose>
            </p>

            <div class="hack-meta" style="display:flex;flex-wrap:wrap;gap:8px;
                                          margin-bottom:16px;font-size:12px;color:var(--text-muted);">
              <c:if test="${not empty h.registrationStartDate}">
                <span>📅 Reg: ${h.registrationStartDate}</span>
              </c:if>
              <c:if test="${not empty h.registrationEndDate}">
                <span>⏳ Until: ${h.registrationEndDate}</span>
              </c:if>
              <c:if test="${not empty h.eventType}">
                <c:choose>
                  <c:when test="${h.eventType == 'ONLINE'}"><span>💻 Online</span></c:when>
                  <c:when test="${h.eventType == 'OFFLINE'}"><span>📍 ${not empty h.location ? h.location : 'Offline'}</span></c:when>
                  <c:otherwise><span>🌐 Hybrid</span></c:otherwise>
                </c:choose>
              </c:if>
            </div>

            <a href="${pageContext.request.contextPath}/judge/submissions?hackathonId=${h.hackathonId}"
               class="cv-btn cv-btn-primary"
               style="display:inline-block;width:100%;text-align:center;box-sizing:border-box;">
              View Submissions →
            </a>

          </div>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>

</main>

<jsp:include page="JudgeFooter.jsp"/>
</body>
</html>
