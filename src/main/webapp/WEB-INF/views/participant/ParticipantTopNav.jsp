<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%-- Usage: set pageTitle and breadcrumb in the including JSP before including this file.
     Example:
       <c:set var="pageTitle" value="My Hackathons" scope="request"/>
       <c:set var="breadcrumb" value="Dashboard > My Hackathons" scope="request"/>
--%>

<div style="margin-bottom:8px;">
  <h1 class="page-title">${not empty pageTitle ? pageTitle : 'Dashboard'}</h1>
  <p class="page-subtitle">
    <c:forEach var="crumb" items="${breadcrumbs}" varStatus="s">
      <c:choose>
        <c:when test="${not empty crumb.url}">
          <a href="${crumb.url}" style="color:var(--text-muted);text-decoration:none;">${crumb.label}</a>
        </c:when>
        <c:otherwise>${crumb.label}</c:otherwise>
      </c:choose>
      <c:if test="${!s.last}"> &rsaquo; </c:if>
    </c:forEach>
    <c:if test="${empty breadcrumbs}">${not empty breadcrumb ? breadcrumb : 'CodeVerse Participant Panel'}</c:if>
  </p>
</div>
