<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Profile — CodeVerse</title>
  <jsp:include page="JudgeHeader.jsp"/>
</head>
<body>

<jsp:include page="JudgeLeftSidebar.jsp">
  <jsp:param name="active" value="profile"/>
</jsp:include>

<main class="cv-main">

  <h1 class="page-title">My Profile</h1>
  <p class="page-subtitle">View and update your judge profile.</p>

  <%-- Alerts --%>
  <c:if test="${not empty success}">
    <div style="background:#d1fae5;border:1px solid #6ee7b7;color:#065f46;
                padding:12px 16px;border-radius:8px;margin-bottom:16px;">
      ✅ Profile updated successfully!
    </div>
  </c:if>
  <c:if test="${error == 'invalidName'}">
    <div style="background:#fee2e2;border:1px solid #fca5a5;color:#991b1b;
                padding:12px 16px;border-radius:8px;margin-bottom:16px;">
      ❌ First name and last name are required.
    </div>
  </c:if>

  <div class="cv-card" style="max-width:640px;">
    <form action="${pageContext.request.contextPath}/judge/profile/save" method="post">

      <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:16px;">

        <div>
          <label style="display:block;font-weight:600;margin-bottom:6px;">
            First Name <span style="color:#dc2626;">*</span>
          </label>
          <input type="text" name="firstName" required
                 value="<c:out value='${user.firstName}'/>"
                 style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                        border-radius:8px;font-size:15px;box-sizing:border-box;"/>
        </div>

        <div>
          <label style="display:block;font-weight:600;margin-bottom:6px;">
            Last Name <span style="color:#dc2626;">*</span>
          </label>
          <input type="text" name="lastName" required
                 value="<c:out value='${user.lastName}'/>"
                 style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                        border-radius:8px;font-size:15px;box-sizing:border-box;"/>
        </div>

      </div>

      <div style="margin-bottom:16px;">
        <label style="display:block;font-weight:600;margin-bottom:6px;">Email</label>
        <input type="text" value="<c:out value='${user.email}'/>" disabled
               style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                      border-radius:8px;font-size:15px;box-sizing:border-box;
                      background:#f3f4f6;color:#6b7280;"/>
      </div>

      <div style="display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:16px;">

        <div>
          <label style="display:block;font-weight:600;margin-bottom:6px;">Contact Number</label>
          <input type="text" name="contactNum"
                 value="<c:out value='${user.contactNum}'/>"
                 style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                        border-radius:8px;font-size:15px;box-sizing:border-box;"/>
        </div>

        <div>
          <label style="display:block;font-weight:600;margin-bottom:6px;">Gender</label>
          <select name="gender"
                  style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                         border-radius:8px;font-size:15px;box-sizing:border-box;">
            <option value="">Select</option>
            <option value="Male"   ${user.gender == 'Male'   ? 'selected' : ''}>Male</option>
            <option value="Female" ${user.gender == 'Female' ? 'selected' : ''}>Female</option>
            <option value="Other"  ${user.gender == 'Other'  ? 'selected' : ''}>Other</option>
          </select>
        </div>

      </div>

      <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:16px;margin-bottom:24px;">

        <div>
          <label style="display:block;font-weight:600;margin-bottom:6px;">City</label>
          <input type="text" name="city"
                 value="<c:out value='${userDetail.city}'/>"
                 style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                        border-radius:8px;font-size:15px;box-sizing:border-box;"/>
        </div>

        <div>
          <label style="display:block;font-weight:600;margin-bottom:6px;">State</label>
          <input type="text" name="state"
                 value="<c:out value='${userDetail.state}'/>"
                 style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                        border-radius:8px;font-size:15px;box-sizing:border-box;"/>
        </div>

        <div>
          <label style="display:block;font-weight:600;margin-bottom:6px;">Country</label>
          <input type="text" name="country"
                 value="<c:out value='${userDetail.country}'/>"
                 style="width:100%;padding:10px 14px;border:1px solid #d1d5db;
                        border-radius:8px;font-size:15px;box-sizing:border-box;"/>
        </div>

      </div>

      <div style="display:flex;gap:10px;">
        <button type="submit" class="cv-btn cv-btn-primary">💾 Save Profile</button>
        <a href="${pageContext.request.contextPath}/judge/changepassword"
           class="cv-btn cv-btn-outline">🔒 Change Password</a>
      </div>

    </form>
  </div>

</main>

<jsp:include page="JudgeFooter.jsp"/>
</body>
</html>
