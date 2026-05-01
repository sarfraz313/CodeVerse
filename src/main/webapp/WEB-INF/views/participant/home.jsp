<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Browse Hackathons — CodeVerse</title>
<jsp:include page="ParticipantHeader.jsp" />
</head>
<body>

	<jsp:include page="ParticipantLeftSidebar.jsp">
		<jsp:param name="active" value="home" />
	</jsp:include>

	<main class="cv-main">

		<h1 class="page-title">Browse Hackathons</h1>
		<p class="page-subtitle">Discover and join exciting hackathons
			from the CodeVerse community.</p>

		<c:choose>
			<c:when test="${empty hackathons}">
				<div class="cv-card">
					<div class="empty-state">
						<div class="empty-icon">🚀</div>
						<p>No hackathons available right now. Check back soon!</p>
					</div>
				</div>
			</c:when>

			<c:otherwise>
				<div class="hack-grid">
					<c:forEach items="${hackathons}" var="h">
						<div class="hack-card">

							<%-- Status Badge
                 HackathonEntity.status values: UPCOMING, ONGOING, COMPLETED --%>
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

							<%-- Category badge (if set) --%>
							<c:if test="${not empty h.category}">
								<span
									style="background: #f0efff; color: #4B49AC; padding: 3px 10px; border-radius: 20px; font-size: 11px; font-weight: 600; margin-left: 6px;">${h.category}</span>
							</c:if>

							<%-- Title --%>
							<h3 style="margin: 12px 0 6px;">${h.title}</h3>

							<%-- Short description --%>
							<p
								style="color: var(--text-muted); font-size: .875rem; line-height: 1.5; margin: 0 0 14px;">
								<c:choose>
									<c:when test="${not empty h.description}">${h.description}</c:when>
									<c:otherwise>No description provided.</c:otherwise>
								</c:choose>
							</p>

							<%-- Meta info — uses correct HackathonEntity field names --%>
							<div class="hack-meta"
								style="display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 16px; font-size: 12px; color: var(--text-muted);">

								<%-- registrationStartDate / registrationEndDate --%>
								<c:if test="${not empty h.registrationStartDate}">
									<span>📅 Reg: ${h.registrationStartDate}</span>
								</c:if>
								<c:if test="${not empty h.registrationEndDate}">
									<span>⏳ Until: ${h.registrationEndDate}</span>
								</c:if>

								<%-- Team size: minTeamSize - maxTeamSize --%>
								<c:if test="${not empty h.minTeamSize}">
									<span>👥 Team: ${h.minTeamSize}–${h.maxTeamSize}</span>
								</c:if>

								<%-- eventType: ONLINE / OFFLINE / HYBRID --%>
								<c:if test="${not empty h.eventType}">
									<c:choose>
										<c:when test="${h.eventType == 'ONLINE'}">
											<span>💻 Online</span>
										</c:when>
										<c:when test="${h.eventType == 'OFFLINE'}">
											<span>📍 ${not empty h.location ? h.location : 'Offline'}</span>
										</c:when>
										<c:otherwise>
											<span>🌐 Hybrid</span>
										</c:otherwise>
									</c:choose>
								</c:if>

								<%-- payment: FREE / PAID --%>
								<c:if test="${not empty h.payment}">
									<c:choose>
										<c:when test="${h.payment == 'FREE'}">
											<span style="color: #16a34a; font-weight: 600;">✅ Free</span>
										</c:when>
										<c:otherwise>
											<span style="color: #dc2626; font-weight: 600;">💳
												Paid</span>
										</c:otherwise>
									</c:choose>
								</c:if>

							</div>

							<%-- View Details button — this was missing before --%>
							<a
								href="${pageContext.request.contextPath}/participant/hackathon/detail?id=${h.hackathonId}"
								class="cv-btn cv-btn-primary"
								style="display: inline-block; width: 100%; text-align: center; box-sizing: border-box;">
								View Details → </a>

						</div>
					</c:forEach>
				</div>
			</c:otherwise>
		</c:choose>

	</main>

	<jsp:include page="ParticipantFooter.jsp" />
</body>
</html>
