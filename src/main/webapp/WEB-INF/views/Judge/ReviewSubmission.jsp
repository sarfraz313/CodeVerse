<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Review Submission — CodeVerse</title>
  <jsp:include page="JudgeHeader.jsp"/>
</head>
<body>

<jsp:include page="JudgeLeftSidebar.jsp">
  <jsp:param name="active" value="hackathons"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">Review Submission</h1>
  <p class="page-subtitle">
    Hackathon: <strong>${not empty hackathon.title ? hackathon.title : '#'.concat(hackathon.hackathonId)}</strong>
    &nbsp;|&nbsp; Team ID: <strong>#${teamId}</strong>
  </p>

  <%-- Success message --%>
  <c:if test="${not empty success}">
    <div style="background:#d1fae5;border:1px solid #6ee7b7;color:#065f46;
                padding:12px 16px;border-radius:8px;margin-bottom:16px;">
      ✅ Review saved successfully!
    </div>
  </c:if>

  <div class="cv-card" style="max-width:600px;">
    <form action="${pageContext.request.contextPath}/judge/review/save" method="post">

      <input type="hidden" name="hackathonId" value="${hackathon.hackathonId}"/>
      <input type="hidden" name="teamId"      value="${teamId}"/>

      <%-- Round --%>
      <div style="margin-bottom:18px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">Round</label>
        <select name="round"
                style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                       border-radius:8px;font-size:15px;box-sizing:border-box;">
          <option value="">Select Round</option>
          <option value="Round 1" ${result.round == 'Round 1' ? 'selected' : ''}>Round 1</option>
          <option value="Round 2" ${result.round == 'Round 2' ? 'selected' : ''}>Round 2</option>
          <option value="Final"   ${result.round == 'Final'   ? 'selected' : ''}>Final</option>
        </select>
      </div>

      <%-- Innovation --%>
      <div style="margin-bottom:18px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">
          Innovation <span style="color:#dc2626;">*</span>
          <span style="font-weight:400;color:var(--text-muted);font-size:13px;">(0 – 100)</span>
        </label>
        <input type="number" name="innovation" min="0" max="100" required
               value="${not empty result.innovation ? result.innovation : ''}"
               style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                      border-radius:8px;font-size:15px;box-sizing:border-box;"/>
      </div>

      <%-- Implementation --%>
      <div style="margin-bottom:18px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">
          Implementation <span style="color:#dc2626;">*</span>
          <span style="font-weight:400;color:var(--text-muted);font-size:13px;">(0 – 100)</span>
        </label>
        <input type="number" name="implementation" min="0" max="100" required
               value="${not empty result.implementation ? result.implementation : ''}"
               style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                      border-radius:8px;font-size:15px;box-sizing:border-box;"/>
      </div>

      <%-- Coding Standard --%>
      <div style="margin-bottom:24px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">
          Coding Standard <span style="color:#dc2626;">*</span>
          <span style="font-weight:400;color:var(--text-muted);font-size:13px;">(0 – 100)</span>
        </label>
        <input type="number" name="codingStandard" min="0" max="100" required
               value="${not empty result.codingStandard ? result.codingStandard : ''}"
               style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                      border-radius:8px;font-size:15px;box-sizing:border-box;"/>
      </div>

      <%-- Total (read-only display) --%>
      <c:if test="${not empty result.innovation}">
        <div style="margin-bottom:24px;padding:12px 16px;background:#f0efff;
                    border-radius:8px;font-weight:600;color:#4B49AC;">
          Total Score: ${result.innovation + result.implementation + result.codingStandard} / 300
        </div>
      </c:if>

      <%-- Buttons --%>
      <div style="display:flex;gap:10px;">
        <button type="submit" class="cv-btn cv-btn-primary">💾 Save Review</button>
        <a href="${pageContext.request.contextPath}/judge/submissions?hackathonId=${hackathon.hackathonId}"
           class="cv-btn cv-btn-outline">← Back to Submissions</a>
      </div>

    </form>
  </div>

</main>

<jsp:include page="JudgeFooter.jsp"/>
</body>
</html>
