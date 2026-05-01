<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Profile — CodeVerse</title>
  <jsp:include page="ParticipantHeader.jsp"/>
</head>
<body>

<jsp:include page="ParticipantLeftSidebar.jsp">
  <jsp:param name="active" value="profile"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">My Profile</h1>
  <p class="page-subtitle">Manage your personal information.</p>

  <c:if test="${success == 'updated'}">
    <div class="cv-alert cv-alert-success">✅ Profile updated successfully.</div>
  </c:if>
  <c:if test="${error == 'invalidName'}">
    <div class="cv-alert cv-alert-error">⚠️ First name and last name are required.</div>
  </c:if>

  <div class="cv-card" style="max-width:820px;">
    <div class="cv-card-title">Personal Information</div>

    <form action="${pageContext.request.contextPath}/participant/profile/save" method="post">
      <div class="cv-form-grid">

        <div class="cv-form-group">
          <label>First Name *</label>
          <input type="text" name="firstName" value="${user.firstName}" required placeholder="e.g. Rahul">
        </div>

        <div class="cv-form-group">
          <label>Last Name *</label>
          <input type="text" name="lastName" value="${user.lastName}" required placeholder="e.g. Patel">
        </div>

        <div class="cv-form-group">
          <label>Email (read-only)</label>
          <input type="email" value="${user.email}" readonly>
        </div>

        <div class="cv-form-group">
          <label>Contact Number</label>
          <input type="text" name="contactNum" value="${user.contactNum}" placeholder="+91 98765 43210">
        </div>

        <div class="cv-form-group">
          <label>Gender</label>
          <select name="gender">
            <option value="">Select Gender</option>
            <option value="Male"   <c:if test="${user.gender == 'Male'}">selected</c:if>>Male</option>
            <option value="Female" <c:if test="${user.gender == 'Female'}">selected</c:if>>Female</option>
            <option value="Other"  <c:if test="${user.gender == 'Other'}">selected</c:if>>Other</option>
          </select>
        </div>

        <div class="cv-form-group">
          <label>Birth Year</label>
          <input type="number" name="birthYear" value="${user.birthYear}" placeholder="e.g. 2000" min="1950" max="2010">
        </div>

        <div class="cv-form-group">
          <label>City</label>
          <input type="text" name="city" value="${userDetail.city}" placeholder="e.g. Ahmedabad">
        </div>

        <div class="cv-form-group">
          <label>State</label>
          <input type="text" name="state" value="${userDetail.state}" placeholder="e.g. Gujarat">
        </div>

        <div class="cv-form-group full">
          <label>Country</label>
          <input type="text" name="country" value="${userDetail.country}" placeholder="e.g. India">
        </div>

      </div>

      <div style="margin-top:24px;display:flex;gap:10px;">
        <button type="submit" class="cv-btn cv-btn-primary">💾 Save Profile</button>
        <a href="${pageContext.request.contextPath}/participant/dashboard" class="cv-btn cv-btn-outline">Cancel</a>
      </div>
    </form>
  </div>

</main>

<jsp:include page="ParticipantFooter.jsp"/>
</body>
</html>
