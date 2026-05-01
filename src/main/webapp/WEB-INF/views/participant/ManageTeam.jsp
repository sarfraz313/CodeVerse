<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Team — CodeVerse</title>
  <jsp:include page="ParticipantHeader.jsp"/>
</head>
<body>

<jsp:include page="ParticipantLeftSidebar.jsp">
  <jsp:param name="active" value="team"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">My Team</h1>
  <p class="page-subtitle">Manage your team for hackathon collaboration.</p>

  <%-- ======================== ALERTS ======================== --%>
  <c:if test="${success == 'created'}">
    <div class="cv-alert cv-alert-success">✅ Team created successfully!</div>
  </c:if>
  <c:if test="${success == 'invited'}">
    <div class="cv-alert cv-alert-success">✅ Invite sent successfully!</div>
  </c:if>
  <c:if test="${success == 'memberAdded'}">
    <div class="cv-alert cv-alert-success">✅ Member added to team.</div>
  </c:if>
  <c:if test="${success == 'memberRemoved'}">
    <div class="cv-alert cv-alert-info">ℹ️ Member removed from team.</div>
  </c:if>
  <c:if test="${success == 'inviteDeclined'}">
    <div class="cv-alert cv-alert-info">ℹ️ Invite declined.</div>
  </c:if>
  <c:if test="${success == 'deleted'}">
    <div class="cv-alert cv-alert-info">ℹ️ Team deleted.</div>
  </c:if>
  <c:if test="${error == 'teamFull'}">
    <div class="cv-alert cv-alert-error">⚠️ Your team has reached the maximum size (5 members).</div>
  </c:if>
  <c:if test="${error == 'alreadyInvited'}">
    <div class="cv-alert cv-alert-error">⚠️ This person has already been invited.</div>
  </c:if>
  <c:if test="${error == 'alreadyInTeam'}">
    <div class="cv-alert cv-alert-error">⚠️ You are already in a team.</div>
  </c:if>
  <c:if test="${error == 'unauthorized'}">
    <div class="cv-alert cv-alert-error">⛔ You are not authorized to do that.</div>
  </c:if>
  <c:if test="${error == 'cannotRemoveSelf'}">
    <div class="cv-alert cv-alert-error">⚠️ You cannot remove yourself. Delete the team instead.</div>
  </c:if>

  <%-- ======================== PENDING INVITES FOR THIS USER ======================== --%>
  <%-- Shown only when user has no team yet and has received invites --%>
  <c:if test="${empty team && not empty myInvites}">
    <div class="cv-card" style="margin-bottom:24px;">
      <div class="cv-card-title">📬 Pending Invites</div>
      <p style="color:var(--text-muted);font-size:.875rem;margin-bottom:16px;">
        You have been invited to join the following teams:
      </p>
      <c:forEach items="${myInvites}" var="inv">
        <div style="display:flex;align-items:center;justify-content:space-between;
                    padding:12px 0;border-bottom:1px solid var(--border);">
          <div>
            <strong>Team #${inv.teamId}</strong>
            <span style="color:var(--text-muted);font-size:.83rem;margin-left:8px;">
              Role: ${not empty inv.roleTitle ? inv.roleTitle : 'Member'}
            </span>
          </div>
          <div style="display:flex;gap:8px;">
            <form action="${pageContext.request.contextPath}/participant/team/invite/accept" method="post">
              <input type="hidden" name="inviteId" value="${inv.hackathonTeamInviteId}">
              <button type="submit" class="cv-btn cv-btn-primary cv-btn-sm">✅ Accept</button>
            </form>
            <form action="${pageContext.request.contextPath}/participant/team/invite/decline" method="post">
              <input type="hidden" name="inviteId" value="${inv.hackathonTeamInviteId}">
              <button type="submit" class="cv-btn cv-btn-outline cv-btn-sm">❌ Decline</button>
            </form>
          </div>
        </div>
      </c:forEach>
    </div>
  </c:if>

  <div style="display:grid;grid-template-columns:1fr 1fr;gap:24px;align-items:start;">

    <%-- ======================== LEFT COLUMN ======================== --%>
    <div>
      <c:choose>

        <%-- NO TEAM YET — show create form --%>
        <c:when test="${empty team}">
          <div class="cv-card">
            <div class="cv-card-title">Create a Team</div>
            <p style="color:var(--text-muted);font-size:.875rem;margin-bottom:16px;">
              You are not part of any team yet. Create one to collaborate!
            </p>
            <form action="${pageContext.request.contextPath}/participant/team/create" method="post">
              <div class="cv-form-group" style="margin-bottom:14px;">
                <label>Team Name *</label>
                <input type="text" name="teamName" required placeholder="e.g. Team Innovate">
              </div>
              <div class="cv-form-group" style="margin-bottom:20px;">
                <label>Hackathon</label>
                <select name="hackathonId">
                  <option value="">— General / All —</option>
                  <%-- myHackathons = List<HackathonParticipantEntity>
                       field: hackathonId --%>
                  <c:forEach items="${myHackathons}" var="mh">
                    <option value="${mh.hackathonId}">Hackathon #${mh.hackathonId}</option>
                  </c:forEach>
                </select>
              </div>
              <button type="submit" class="cv-btn cv-btn-primary">👥 Create Team</button>
            </form>
          </div>
        </c:when>

        <%-- HAS TEAM — show team details and members --%>
        <%-- team       = HackathonTeamEntity
             members    = List<UserEntity>  (passed separately from controller)
             pendingInvites = List<HackathonTeamInviteEntity> --%>
        <c:otherwise>
          <div class="cv-card">

            <%-- Team header --%>
            <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:16px;">
              <div class="cv-card-title" style="margin-bottom:0;">
                ${team.teamName}
                <span style="font-size:.75rem;color:var(--text-muted);font-weight:400;margin-left:8px;">
                  #${team.hackathonTeamId}
                </span>
              </div>
              <%-- members = List<UserEntity> from controller --%>
              <span style="background:var(--primary-light);color:var(--primary);padding:3px 10px;
                           border-radius:20px;font-size:.75rem;font-weight:700;">
                ${members.size()} / 5 members
              </span>
            </div>

            <%-- Hackathon info --%>
            <c:if test="${not empty team.hackathonId}">
              <p style="font-size:.83rem;color:var(--text-muted);margin-bottom:4px;">
                Hackathon: <strong>#${team.hackathonId}</strong>
              </p>
            </c:if>

            <%-- Team status --%>
            <p style="font-size:.83rem;color:var(--text-muted);margin-bottom:16px;">
              Status:
              <span style="background:#e0f7f0;color:#0a7c5c;padding:2px 8px;
                           border-radius:20px;font-size:.75rem;font-weight:700;">
                ${team.teamStatus}
              </span>
            </p>

            <%-- Member list --%>
            <%-- members = List<UserEntity>: userId, firstName, lastName, email --%>
            <div style="font-weight:600;font-size:.83rem;color:var(--text-muted);
                        margin-bottom:10px;text-transform:uppercase;letter-spacing:.05em;">
              Members
            </div>

            <c:choose>
              <c:when test="${empty members}">
                <p style="color:var(--text-muted);font-size:.875rem;">No members yet.</p>
              </c:when>
              <c:otherwise>
                <c:forEach items="${members}" var="member">
                  <div style="display:flex;align-items:center;gap:12px;
                              padding:10px 0;border-bottom:1px solid var(--border);">

                    <%-- Avatar initials --%>
                    <div style="width:38px;height:38px;border-radius:50%;
                                background:var(--primary-light);color:var(--primary);
                                display:flex;align-items:center;justify-content:center;
                                font-weight:700;font-size:.875rem;flex-shrink:0;">
                      ${member.firstName.substring(0,1)}${member.lastName.substring(0,1)}
                    </div>

                    <%-- Name + email --%>
                    <div style="flex:1;min-width:0;">
                      <div style="font-weight:600;font-size:.9rem;">
                        ${member.firstName} ${member.lastName}
                        <%-- Leader badge --%>
                        <c:if test="${team.teamLeaderId == member.userId}">
                          <span style="font-size:.65rem;background:#fef3c7;color:#92400e;
                                       padding:2px 7px;border-radius:20px;margin-left:6px;">
                            👑 Leader
                          </span>
                        </c:if>
                        <%-- You badge --%>
                        <c:if test="${member.userId == sessionScope.user.userId}">
                          <span style="font-size:.65rem;background:var(--primary-light);
                                       color:var(--primary);padding:2px 7px;
                                       border-radius:20px;margin-left:4px;">
                            You
                          </span>
                        </c:if>
                      </div>
                      <div style="font-size:.8rem;color:var(--text-muted);
                                  white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">
                        ${member.email}
                      </div>
                    </div>

                    <%-- Remove button — only leader can remove, cannot remove self --%>
                    <c:if test="${team.teamLeaderId == sessionScope.user.userId
                                  && member.userId != sessionScope.user.userId}">
                      <form action="${pageContext.request.contextPath}/participant/team/remove"
                            method="post" style="margin:0;">
                        <input type="hidden" name="memberId" value="${member.userId}">
                        <input type="hidden" name="teamId"   value="${team.hackathonTeamId}">
                        <button type="submit" class="cv-btn cv-btn-danger cv-btn-sm"
                                onclick="return confirm('Remove this member?')">Remove</button>
                      </form>
                    </c:if>

                  </div>
                </c:forEach>
              </c:otherwise>
            </c:choose>

            <%-- Pending invites sent by this team --%>
            <c:if test="${not empty pendingInvites}">
              <div style="margin-top:20px;">
                <div style="font-weight:600;font-size:.83rem;color:var(--text-muted);
                            margin-bottom:10px;text-transform:uppercase;letter-spacing:.05em;">
                  Pending Invites
                </div>
                <c:forEach items="${pendingInvites}" var="pi">
                  <div style="display:flex;align-items:center;justify-content:space-between;
                              padding:8px 0;border-bottom:1px solid var(--border);
                              font-size:.875rem;">
                    <span style="color:var(--text-muted);">
                      📧 ${pi.invitedEmail}
                      <span style="font-size:.75rem;margin-left:6px;
                                   background:#fef9c3;color:#854d0e;
                                   padding:1px 6px;border-radius:10px;">
                        PENDING
                      </span>
                    </span>
                    <span style="font-size:.75rem;color:var(--text-muted);">
                      ${pi.createdAt}
                    </span>
                  </div>
                </c:forEach>
              </div>
            </c:if>

          </div>
        </c:otherwise>
      </c:choose>
    </div>

    <%-- ======================== RIGHT COLUMN — only for team leader ======================== --%>
    <%-- team.teamLeaderId matches entity field name --%>
    <c:if test="${not empty team && team.teamLeaderId == sessionScope.user.userId}">
      <div>

        <%-- Invite by email — uses /participant/team/invite (correct URL) --%>
        <div class="cv-card" style="margin-bottom:24px;">
          <div class="cv-card-title">➕ Invite Member</div>
          <p style="color:var(--text-muted);font-size:.875rem;margin-bottom:16px;">
            Enter the email address of the participant you want to invite.
          </p>
          <form action="${pageContext.request.contextPath}/participant/team/invite" method="post">
            <%-- hackathonTeamId = correct field name from HackathonTeamEntity --%>
            <input type="hidden" name="teamId" value="${team.hackathonTeamId}">
            <div class="cv-form-group" style="margin-bottom:14px;">
              <label>Email Address *</label>
              <input type="email" name="email" required placeholder="participant@example.com">
            </div>
            <div class="cv-form-group" style="margin-bottom:20px;">
              <label>Role (optional)</label>
              <select name="roleTitle">
                <option value="Member">Member</option>
                <option value="Developer">Developer</option>
                <option value="Designer">Designer</option>
                <option value="Manager">Manager</option>
              </select>
            </div>
            <button type="submit" class="cv-btn cv-btn-primary">📨 Send Invite</button>
          </form>
        </div>

        <%-- Danger Zone — delete team --%>
        <div class="cv-card" style="border:1px solid var(--danger,#dc3545);">
          <div class="cv-card-title" style="color:var(--danger,#dc3545);">⚠️ Danger Zone</div>
          <p style="font-size:.83rem;color:var(--text-muted);margin-bottom:14px;">
            Deleting the team is permanent and cannot be undone. All members will be removed.
          </p>
          <form action="${pageContext.request.contextPath}/participant/team/delete" method="post">
            <%-- hackathonTeamId = correct field name from HackathonTeamEntity --%>
            <input type="hidden" name="teamId" value="${team.hackathonTeamId}">
            <button type="submit" class="cv-btn cv-btn-danger"
                    onclick="return confirm('Are you sure you want to delete this team?')">
              🗑️ Delete Team
            </button>
          </form>
        </div>

      </div>
    </c:if>

  </div>

</main>

<jsp:include page="ParticipantFooter.jsp"/>
</body>
</html>
