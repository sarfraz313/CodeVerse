<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Hackathons — CodeVerse</title>
  <jsp:include page="ParticipantHeader.jsp"/>
</head>
<body>

<jsp:include page="ParticipantLeftSidebar.jsp">
  <jsp:param name="active" value="myhackathon"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">My Hackathons</h1>
  <p class="page-subtitle">All hackathons you have joined.</p>

  <div class="cv-card">
    <c:choose>
      <c:when test="${empty myHackathons}">
        <div class="empty-state">
          <div class="empty-icon">🏅</div>
          <p>You haven't joined any hackathons yet.</p>
          <a href="${pageContext.request.contextPath}/participant/home"
             class="cv-btn cv-btn-primary" style="margin-top:16px;">Browse Hackathons</a>
        </div>
      </c:when>
      <c:otherwise>
        <div class="cv-table-wrap">
          <table class="cv-table">
            <thead>
              <tr>
                <th>#</th>
                <th>Hackathon ID</th>
                <th>Joined Date</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${myHackathons}" var="mh" varStatus="s">
                <tr>
                  <td>${s.count}</td>
                  <td><strong>#${mh.hackathonId}</strong></td>
                  <td>${mh.joinedDate}</td>
                  <td style="display:flex;gap:8px;flex-wrap:wrap;">
                    <a href="${pageContext.request.contextPath}/participant/hackathon/detail?id=${mh.hackathonId}"
                       class="cv-btn cv-btn-primary cv-btn-sm">Details</a>
                    <a href="${pageContext.request.contextPath}/participant/submission?hackathonId=${mh.hackathonId}"
                       class="cv-btn cv-btn-outline cv-btn-sm">Submit</a>
                    <a href="${pageContext.request.contextPath}/participant/leaderboard?hackathonId=${mh.hackathonId}"
                       class="cv-btn cv-btn-outline cv-btn-sm">Leaderboard</a>
                  </td>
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
