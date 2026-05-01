<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Change Password — CodeVerse</title>
  <jsp:include page="JudgeHeader.jsp"/>
</head>
<body>

<jsp:include page="JudgeLeftSidebar.jsp">
  <jsp:param name="active" value="changepassword"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">Change Password</h1>
  <p class="page-subtitle">Update your account password.</p>

  <%-- Success / Error alerts --%>
  <c:if test="${not empty success}">
    <div style="background:#d1fae5;border:1px solid #6ee7b7;color:#065f46;
                padding:12px 16px;border-radius:8px;margin-bottom:16px;">
      ✅ Password updated successfully!
    </div>
  </c:if>
  <c:if test="${error == 'wrongPassword'}">
    <div style="background:#fee2e2;border:1px solid #fca5a5;color:#991b1b;
                padding:12px 16px;border-radius:8px;margin-bottom:16px;">
      ❌ Current password is incorrect.
    </div>
  </c:if>
  <c:if test="${error == 'passwordMismatch'}">
    <div style="background:#fee2e2;border:1px solid #fca5a5;color:#991b1b;
                padding:12px 16px;border-radius:8px;margin-bottom:16px;">
      ❌ New passwords do not match.
    </div>
  </c:if>

  <div class="cv-card" style="max-width:500px;">
    <form action="${pageContext.request.contextPath}/judge/password/update" method="post">

      <div style="margin-bottom:18px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">
          Current Password <span style="color:#dc2626;">*</span>
        </label>
        <input type="password" name="currentPassword" required
               style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                      border-radius:8px;font-size:15px;box-sizing:border-box;"/>
      </div>

      <div style="margin-bottom:18px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">
          New Password <span style="color:#dc2626;">*</span>
        </label>
        <input type="password" name="newPassword" required
               style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                      border-radius:8px;font-size:15px;box-sizing:border-box;"/>
      </div>

      <div style="margin-bottom:24px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">
          Confirm New Password <span style="color:#dc2626;">*</span>
        </label>
        <input type="password" name="confirmPassword" required
               style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                      border-radius:8px;font-size:15px;box-sizing:border-box;"/>
      </div>

      <button type="submit" class="cv-btn cv-btn-primary">🔒 Update Password</button>

    </form>
  </div>

</main>

<jsp:include page="JudgeFooter.jsp"/>
</body>
</html>
