<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Submissions — CodeVerse</title>
  <jsp:include page="JudgeHeader.jsp"/>
</head>
<body>

<jsp:include page="JudgeLeftSidebar.jsp">
  <jsp:param name="active" value="hackathons"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">Submissions</h1>
  <p class="page-subtitle">
    Reviewing submissions for:
    <strong>${not empty hackathon.title ? hackathon.title : 'Hackathon #'.concat(hackathon.hackathonId)}</strong>
  </p>

  <div class="cv-card">
    <c:choose>
      <c:when test="${empty participants}">
        <div class="empty-state">
          <div class="empty-icon">📭</div>
          <p>No participants have joined this hackathon yet.</p>
          <a href="${pageContext.request.contextPath}/judge/hackathons"
             class="cv-btn cv-btn-outline" style="margin-top:16px;">← Back to Hackathons</a>
        </div>
      </c:when>
      <c:otherwise>
        <div style="margin-bottom:16px;">
          <a href="${pageContext.request.contextPath}/judge/hackathons"
             class="cv-btn cv-btn-outline cv-btn-sm">← Back</a>
        </div>
        <div class="cv-table-wrap">
          <table class="cv-table">
            <thead>
              <tr>
                <th>#</th>
                <th>Participant ID</th>
                <th>Joined Date</th>
                <th>Review Status</th>
                <th>Total Score</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${participants}" var="p" varStatus="s">
                <c:set var="reviewed" value="false"/>
                <c:set var="totalScore" value="—"/>
                <c:forEach items="${results}" var="r">
                  <c:if test="${r.teamId == p.participantId}">
                    <c:set var="reviewed" value="true"/>
                    <c:set var="totalScore" value="${r.innovation + r.implementation + r.codingStandard}"/>
                  </c:if>
                </c:forEach>
                <tr>
                  <td>${s.count}</td>
                  <td><strong>#${p.participantId}</strong></td>
                  <td>${p.joinedDate}</td>
                  <td>
                    <c:choose>
                      <c:when test="${reviewed == 'true'}">
                        <span style="color:#16a34a;font-weight:600;">✅ Reviewed</span>
                      </c:when>
                      <c:otherwise>
                        <span style="color:#dc2626;font-weight:600;">⏳ Pending</span>
                      </c:otherwise>
                    </c:choose>
                  </td>
                  <td>${totalScore}</td>
                  <td>
                    <a href="${pageContext.request.contextPath}/judge/review?hackathonId=${hackathon.hackathonId}&teamId=${p.participantId}"
                       class="cv-btn cv-btn-primary cv-btn-sm">
                      ${reviewed == 'true' ? 'Edit Review' : 'Review'}
                    </a>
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

<jsp:include page="JudgeFooter.jsp"/>
</body>
</html>
