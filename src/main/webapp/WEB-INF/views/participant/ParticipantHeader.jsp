<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<jsp:include page="ParticipantCSS.jsp"/>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

<header class="cv-header">
  <a class="brand" href="${pageContext.request.contextPath}/participant/dashboard">
    Code<span>Verse</span>
  </a>

  <div class="top-actions">
    <div class="user-badge">
      <div class="avatar">
        <c:choose>
          <c:when test="${not empty sessionScope.user.firstName and not empty sessionScope.user.lastName}">
            ${fn:substring(sessionScope.user.firstName, 0, 1)}${fn:substring(sessionScope.user.lastName, 0, 1)}
          </c:when>
          <c:when test="${not empty sessionScope.user.firstName}">
            ${fn:substring(sessionScope.user.firstName, 0, 1)}
          </c:when>
          <c:otherwise>P</c:otherwise>
        </c:choose>
      </div>
      <c:choose>
        <c:when test="${not empty sessionScope.user.firstName}">
          ${sessionScope.user.firstName}
          <c:if test="${not empty sessionScope.user.lastName}"> ${sessionScope.user.lastName}</c:if>
        </c:when>
        <c:otherwise>Participant</c:otherwise>
      </c:choose>
    </div>
    <a href="${pageContext.request.contextPath}/logout"
       style="color:rgba(255,255,255,.6);font-size:.85rem;text-decoration:none;padding:6px 12px;border-radius:8px;border:1px solid rgba(255,255,255,.12);">
      <i class="fa fa-sign-out-alt"></i> Logout
    </a>
  </div>
</header>
