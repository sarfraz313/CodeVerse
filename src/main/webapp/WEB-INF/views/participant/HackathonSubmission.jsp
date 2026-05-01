<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Submission — CodeVerse</title>
  <jsp:include page="ParticipantHeader.jsp"/>
</head>
<body>

<jsp:include page="ParticipantLeftSidebar.jsp">
  <jsp:param name="active" value="submission"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">My Submission</h1>
  <p class="page-subtitle">Submit your project for the hackathon.</p>

  <!-- Alerts -->
  <c:if test="${success == 'submitted'}">
    <div class="cv-alert cv-alert-success">✅ Your submission was saved successfully!</div>
  </c:if>
  <c:if test="${error == 'notJoined'}">
    <div class="cv-alert cv-alert-error">⚠️ You must join a hackathon before submitting.</div>
  </c:if>
  <c:if test="${error == 'closed'}">
    <div class="cv-alert cv-alert-error">⛔ This hackathon is closed. Submissions are no longer accepted.</div>
  </c:if>

  <!-- Select Hackathon (if no hackathonId in param) -->
  <c:if test="${empty selectedHackathon && not empty myHackathons}">
    <div class="cv-card" style="max-width:500px;">
      <div class="cv-card-title">Select Hackathon</div>
      <form method="get" action="${pageContext.request.contextPath}/participant/submission">
        <div class="cv-form-group">
          <label>Choose a hackathon to submit for:</label>
          <select name="hackathonId" required>
            <option value="">— Select —</option>
            <c:forEach items="${myHackathons}" var="mh">
              <option value="${mh.hackathonId}">${mh.hackathonId}</option>
            </c:forEach>
          </select>
        </div>
        <button type="submit" class="cv-btn cv-btn-primary" style="margin-top:14px;">Continue →</button>
      </form>
    </div>
  </c:if>

  <!-- Submission Form -->
  <c:if test="${not empty selectedHackathon}">
    <div class="cv-card" style="max-width:700px;">
      <div class="cv-card-title">Submit for: <span style="color:var(--primary)">${selectedHackathon.title}</span></div>

      <!-- Show existing submission if any -->
      <c:if test="${not empty existingSubmission}">
        <div class="cv-alert cv-alert-info">
          ℹ️ You already have a submission. You can update it below.
        </div>
      </c:if>

      <form action="${pageContext.request.contextPath}/participant/submission/save" method="post">
        <input type="hidden" name="hackathonId" value="${selectedHackathon.hackathonId}">

        <div style="display:flex;flex-direction:column;gap:16px;">

          <div class="cv-form-group">
            <label>Project Title *</label>
            <input type="text" name="projectTitle" required
                   value="${existingSubmission.projectTitle}"
                   placeholder="e.g. SmartFarm AI Dashboard">
          </div>

          <div class="cv-form-group">
            <label>Project Description *</label>
            <textarea name="description" rows="4" required
                      placeholder="Describe your project, its purpose, and what problems it solves..."
                      style="resize:vertical;">${existingSubmission.description}</textarea>
          </div>

          <div class="cv-form-group">
            <label>GitHub / Repository URL</label>
            <input type="url" name="repoUrl"
                   value="${existingSubmission.repoUrl}"
                   placeholder="https://github.com/yourname/project">
          </div>

          <div class="cv-form-group">
            <label>Demo / Live URL</label>
            <input type="url" name="demoUrl"
                   value="${existingSubmission.demoUrl}"
                   placeholder="https://yourproject.vercel.app">
          </div>

          <div class="cv-form-group">
            <label>Tech Stack Used</label>
            <input type="text" name="techStack"
                   value="${existingSubmission.techStack}"
                   placeholder="e.g. Spring Boot, React, MySQL">
          </div>

        </div>

        <div style="margin-top:24px;display:flex;gap:10px;">
          <button type="submit" class="cv-btn cv-btn-primary">
            ${not empty existingSubmission ? '🔄 Update Submission' : '📤 Submit Project'}
          </button>
          <a href="${pageContext.request.contextPath}/participant/myhackathon" class="cv-btn cv-btn-outline">Cancel</a>
        </div>
      </form>
    </div>
  </c:if>

  <c:if test="${empty myHackathons && empty selectedHackathon}">
    <div class="cv-card">
      <div class="empty-state">
        <div class="empty-icon">📭</div>
        <p>You haven't joined any hackathons yet.</p>
        <a href="${pageContext.request.contextPath}/participant/home"
           class="cv-btn cv-btn-primary" style="margin-top:16px;">Browse Hackathons</a>
      </div>
    </div>
  </c:if>

</main>

<jsp:include page="ParticipantFooter.jsp"/>
</body>
</html>
