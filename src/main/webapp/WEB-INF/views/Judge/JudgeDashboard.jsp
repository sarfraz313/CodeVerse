<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Judge Dashboard — CodeVerse</title>
  <jsp:include page="JudgeHeader.jsp"/>
</head>
<body>

<jsp:include page="JudgeLeftSidebar.jsp">
  <jsp:param name="active" value="dashboard"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">
    Welcome back, <c:out value="${sessionScope.user.firstName != null ? sessionScope.user.firstName : 'Judge'}"/> 👋
  </h1>
  <p class="page-subtitle">Here's your judging overview for CodeVerse.</p>

  <!-- Stats -->
  <div class="stats-grid">
    <div class="stat-card">
      <div class="stat-icon">🏆</div>
      <div class="stat-val">${totalAssigned != null ? totalAssigned : 0}</div>
      <div class="stat-lbl">Hackathons Assigned</div>
    </div>
    <div class="stat-card">
      <div class="stat-icon">📝</div>
      <div class="stat-val">${totalReviews != null ? totalReviews : 0}</div>
      <div class="stat-lbl">Reviews Submitted</div>
    </div>
    <div class="stat-card">
      <div class="stat-icon">⏳</div>
      <div class="stat-val">${(totalAssigned != null ? totalAssigned : 0) - (totalReviews != null ? totalReviews : 0)}</div>
      <div class="stat-lbl">Pending Reviews</div>
    </div>
  </div>

  <!-- Quick Actions -->
  <div class="cv-card">
    <div class="cv-card-title">Quick Actions</div>
    <div style="display:flex;flex-wrap:wrap;gap:10px;">
      <a href="${pageContext.request.contextPath}/judge/hackathons"     class="cv-btn cv-btn-primary">🏅 My Hackathons</a>
      <a href="${pageContext.request.contextPath}/judge/profile"        class="cv-btn cv-btn-outline">⚙️ Profile</a>
      <a href="${pageContext.request.contextPath}/judge/changepassword" class="cv-btn cv-btn-outline">🔒 Change Password</a>
    </div>
  </div>

  <!-- Recent Assignments -->
  <c:if test="${not empty recentAssignments}">
    <div class="cv-card">
      <div class="cv-card-title">Recently Assigned Hackathons</div>
      <div class="cv-table-wrap">
        <table class="cv-table">
          <thead>
            <tr><th>#</th><th>Hackathon ID</th><th>Assigned Date</th><th>Action</th></tr>
          </thead>
          <tbody>
            <c:forEach items="${recentAssignments}" var="a" varStatus="s">
              <tr>
                <td>${s.count}</td>
                <td><strong>#${a.hackathonId}</strong></td>
                <td>${a.assignedAt}</td>
                <td>
                  <a href="${pageContext.request.contextPath}/judge/submissions?hackathonId=${a.hackathonId}"
                     class="cv-btn cv-btn-primary cv-btn-sm">Review</a>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>
    </div>
  </c:if>

</main>

<jsp:include page="JudgeFooter.jsp"/>
</body>
</html>
