<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<nav class="cv-sidebar">

  <div class="section-label">Main</div>

  <a class="nav-link ${param.active == 'dashboard' ? 'active' : ''}"
     href="${pageContext.request.contextPath}/participant/dashboard">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
      <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
    </svg>
    Dashboard
  </a>

  <a class="nav-link ${param.active == 'home' ? 'active' : ''}"
     href="${pageContext.request.contextPath}/participant/home">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <path d="M3 9l9-7 9 7v11a2 2 0 01-2 2H5a2 2 0 01-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/>
    </svg>
    Browse Hackathons
  </a>

  <a class="nav-link ${param.active == 'myhackathon' ? 'active' : ''}"
     href="${pageContext.request.contextPath}/participant/myhackathon">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <path d="M12 2l3.09 6.26L22 9.27l-5 4.87L18.18 21 12 17.77 5.82 21 7 14.14l-5-4.87 6.91-1.01z"/>
    </svg>
    My Hackathons
  </a>

  <div class="section-label">Compete</div>

  <a class="nav-link ${param.active == 'leaderboard' ? 'active' : ''}"
     href="${pageContext.request.contextPath}/participant/LeaderBoard">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/>
      <line x1="6" y1="20" x2="6" y2="14"/>
    </svg>
    Leaderboard
  </a>

  <a class="nav-link ${param.active == 'team' ? 'active' : ''}"
     href="${pageContext.request.contextPath}/participant/team">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/>
      <circle cx="9" cy="7" r="4"/>
      <path d="M23 21v-2a4 4 0 00-3-3.87"/><path d="M16 3.13a4 4 0 010 7.75"/>
    </svg>
    My Team
  </a>

  <a class="nav-link ${param.active == 'submission' ? 'active' : ''}"
     href="${pageContext.request.contextPath}/participant/submission">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <path d="M21 15v4a2 2 0 01-2 2H5a2 2 0 01-2-2v-4"/>
      <polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/>
    </svg>
    My Submission
  </a>

  <div class="section-label">Account</div>

  <a class="nav-link ${param.active == 'profile' ? 'active' : ''}"
     href="${pageContext.request.contextPath}/participant/ParticipantProfile">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/>
    </svg>
    My Profile
  </a>

  <a class="nav-link danger" href="${pageContext.request.contextPath}/logout">
    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
      <path d="M9 21H5a2 2 0 01-2-2V5a2 2 0 012-2h4"/>
      <polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/>
    </svg>
    Logout
  </a>

</nav>
