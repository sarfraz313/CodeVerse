<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Hackathon Detail — CodeVerse</title>
  <jsp:include page="ParticipantHeader.jsp"/>
</head>
<body>

<jsp:include page="ParticipantLeftSidebar.jsp">
  <jsp:param name="active" value="home"/>
</jsp:include>

<main class="cv-main">

  <%-- Hackathon not found --%>
  <c:if test="${empty hackathon}">
    <div class="cv-alert cv-alert-error">⚠️ Hackathon not found.</div>
    <a href="${pageContext.request.contextPath}/participant/home"
       class="cv-btn cv-btn-outline" style="margin-top:16px;">← Back to Browse</a>
  </c:if>

  <c:if test="${not empty hackathon}">

    <%-- Breadcrumb --%>
    <p class="page-subtitle" style="margin-bottom:12px;">
      <a href="${pageContext.request.contextPath}/participant/home"
         style="color:var(--text-muted);text-decoration:none;">Browse</a>
      &rsaquo; ${hackathon.title}
    </p>

    <%-- Hero Banner --%>
    <div class="cv-card" style="position:relative;overflow:hidden;
                                background:#1e1b4b;color:#fff;padding:36px;
                                margin-bottom:24px;">
      <div style="position:absolute;top:0;left:0;right:0;bottom:0;
                  background:linear-gradient(135deg,rgba(75,73,172,.7),
                  rgba(125,167,251,.3));pointer-events:none;"></div>
      <div style="position:relative;z-index:1;">

        <%-- Status badge — UPCOMING / ONGOING / COMPLETED --%>
        <c:choose>
          <c:when test="${hackathon.status == 'ONGOING'}">
            <span class="badge badge-active" style="margin-bottom:12px;">🟢 Ongoing</span>
          </c:when>
          <c:when test="${hackathon.status == 'UPCOMING'}">
            <span class="badge badge-upcoming" style="margin-bottom:12px;">🔵 Upcoming</span>
          </c:when>
          <c:otherwise>
            <span class="badge badge-closed" style="margin-bottom:12px;">⚫ Completed</span>
          </c:otherwise>
        </c:choose>

        <c:if test="${not empty hackathon.category}">
          <span style="background:rgba(255,255,255,.15);color:#fff;padding:3px 12px;
                       border-radius:20px;font-size:12px;margin-left:8px;">
            ${hackathon.category}
          </span>
        </c:if>

        <h1 style="font-size:1.9rem;font-weight:800;margin:12px 0 10px;">
          ${hackathon.title}
        </h1>
        <p style="color:rgba(255,255,255,.75);max-width:600px;line-height:1.6;margin:0;">
          <c:choose>
            <c:when test="${not empty hackathon.description}">${hackathon.description}</c:when>
            <c:otherwise>No description provided.</c:otherwise>
          </c:choose>
        </p>
      </div>
    </div>

    <%-- Alerts --%>
    <c:if test="${success == 'joined'}">
      <div class="cv-alert cv-alert-success">🎉 You have successfully joined this hackathon!</div>
    </c:if>
    <c:if test="${error == 'alreadyJoined'}">
      <div class="cv-alert cv-alert-info">ℹ️ You have already joined this hackathon.</div>
    </c:if>
    <c:if test="${error == 'closed'}">
      <div class="cv-alert cv-alert-error">⛔ This hackathon is not open for registration.</div>
    </c:if>
    <c:if test="${error == 'notFound'}">
      <div class="cv-alert cv-alert-error">⚠️ Hackathon not found.</div>
    </c:if>

    <%-- Two column layout --%>
    <div style="display:grid;grid-template-columns:2fr 1fr;gap:24px;align-items:start;">

      <%-- LEFT: Details table --%>
      <div>
        <div class="cv-card">
          <div class="cv-card-title">Hackathon Details</div>
          <table style="width:100%;font-size:.9rem;border-collapse:collapse;">

            <tr>
              <td style="padding:10px 0;color:var(--text-muted);width:160px;font-weight:600;">
                🆔 ID
              </td>
              <td style="padding:10px 0;">#${hackathon.hackathonId}</td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">📋 Status</td>
              <td style="padding:10px 0;">${hackathon.status}</td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">🎯 Category</td>
              <td style="padding:10px 0;">
                <c:choose>
                  <c:when test="${not empty hackathon.category}">${hackathon.category}</c:when>
                  <c:otherwise><span style="color:var(--text-muted);">—</span></c:otherwise>
                </c:choose>
              </td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">💻 Event Type</td>
              <td style="padding:10px 0;">${hackathon.eventType}</td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">💳 Payment</td>
              <td style="padding:10px 0;">${hackathon.payment}</td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">👥 Team Size</td>
              <td style="padding:10px 0;">
                ${hackathon.minTeamSize} – ${hackathon.maxTeamSize} members
              </td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">📍 Location</td>
              <td style="padding:10px 0;">
                <c:choose>
                  <c:when test="${not empty hackathon.location}">${hackathon.location}</c:when>
                  <c:otherwise><span style="color:var(--text-muted);">—</span></c:otherwise>
                </c:choose>
              </td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">
                📅 Reg. Start
              </td>
              <td style="padding:10px 0;">${hackathon.registrationStartDate}</td>
            </tr>

            <tr style="border-top:1px solid var(--border);">
              <td style="padding:10px 0;color:var(--text-muted);font-weight:600;">
                ⏳ Reg. End
              </td>
              <td style="padding:10px 0;">${hackathon.registrationEndDate}</td>
            </tr>

          </table>
        </div>
      </div>

      <%-- RIGHT: Join / already joined --%>
      <div>
        <div class="cv-card" style="text-align:center;">
          <div class="cv-card-title">Participation</div>

          <c:choose>

            <%-- Already joined --%>
            <c:when test="${alreadyJoined}">
              <div style="background:#f0fdf4;border:1px solid #86efac;border-radius:8px;
                          padding:12px;margin-bottom:16px;">
                <p style="color:#16a34a;font-weight:600;margin:0;font-size:.9rem;">
                  ✅ You are registered for this hackathon
                </p>
              </div>
              <a href="${pageContext.request.contextPath}/participant/submission?hackathonId=${hackathon.hackathonId}"
                 class="cv-btn cv-btn-primary"
                 style="width:100%;display:block;margin-bottom:8px;box-sizing:border-box;">
                📤 Submit Project
              </a>
              <a href="${pageContext.request.contextPath}/participant/leaderboard?hackathonId=${hackathon.hackathonId}"
                 class="cv-btn cv-btn-outline"
                 style="width:100%;display:block;box-sizing:border-box;">
                📊 View Leaderboard
              </a>
            </c:when>

            <%-- Open for registration: UPCOMING or ONGOING --%>
            <c:when test="${hackathon.status == 'UPCOMING' || hackathon.status == 'ONGOING'}">
              <p style="color:var(--text-muted);margin-bottom:16px;font-size:.9rem;">
                Join now to compete and showcase your skills!
              </p>
              <form action="${pageContext.request.contextPath}/participant/hackathon/join"
                    method="post">
                <input type="hidden" name="hackathonId" value="${hackathon.hackathonId}">
                <button type="submit" class="cv-btn cv-btn-primary"
                        style="width:100%;font-size:1rem;padding:13px;">
                  🚀 Join Hackathon
                </button>
              </form>
            </c:when>

            <%-- Closed --%>
            <c:otherwise>
              <div style="background:#fef2f2;border:1px solid #fca5a5;border-radius:8px;
                          padding:12px;">
                <p style="color:#dc2626;font-weight:600;margin:0;font-size:.9rem;">
                  ⛔ Registrations are closed
                </p>
              </div>
            </c:otherwise>

          </c:choose>
        </div>
      </div>

    </div>

  </c:if>

</main>

<jsp:include page="ParticipantFooter.jsp"/>
</body>
</html>
