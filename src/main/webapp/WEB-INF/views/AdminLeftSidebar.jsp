<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<nav class="cv-admin-sidebar">

  <%-- MAIN --%>
  <div class="sec-label">Main</div>

  <a class="nav-item ${pageContext.request.servletPath.contains('Dashboard') ? 'active' : ''}"
     href="admin-Dashboard">
    <span class="nav-icon"><i class="bi bi-grid-fill"></i></span>
    Dashboard
  </a>

  <%-- MANAGE --%>
  <div class="sec-label">Manage</div>

  <%-- Category --%>
  <a class="nav-item" data-bs-toggle="collapse" href="#categoryMenu"
     role="button" aria-expanded="true" aria-controls="categoryMenu">
    <span class="nav-icon"><i class="bi bi-tag-fill"></i></span>
    Category
    <i class="bi bi-chevron-down nav-arrow"></i>
  </a>
  <div class="collapse show sub-menu" id="categoryMenu">
    <a class="sub-link ${pageContext.request.servletPath.contains('NewCategory') ? 'active' : ''}"
       href="NewCategory">
      New Category
    </a>
    <a class="sub-link ${pageContext.request.servletPath.contains('listCategory') ? 'active' : ''}"
       href="listCategory">
      List Category
    </a>
  </div>

  <%-- Hackathon --%>
  <a class="nav-item" data-bs-toggle="collapse" href="#hackathonMenu"
     role="button" aria-expanded="true" aria-controls="hackathonMenu">
    <span class="nav-icon"><i class="bi bi-trophy-fill"></i></span>
    Hackathon
    <i class="bi bi-chevron-down nav-arrow"></i>
  </a>
  <div class="collapse show sub-menu" id="hackathonMenu">
    <a class="sub-link ${pageContext.request.servletPath.contains('NewHackathon') ? 'active' : ''}"
       href="NewHackathon">
      New Hackathon
    </a>
    <a class="sub-link ${pageContext.request.servletPath.contains('ListHackathon') ? 'active' : ''}"
       href="ListHackathon">
      List Hackathon
    </a>
  </div>

  <%-- Users --%>
  <a class="nav-item" data-bs-toggle="collapse" href="#userMenu"
     role="button" aria-expanded="true" aria-controls="userMenu">
    <span class="nav-icon"><i class="bi bi-people-fill"></i></span>
    Users
    <i class="bi bi-chevron-down nav-arrow"></i>
  </a>
  <div class="collapse show sub-menu" id="userMenu">
    <a class="sub-link ${pageContext.request.servletPath.contains('ListUser') ? 'active' : ''}"
       href="ListUser">
      List Users
    </a>
    <a class="sub-link ${pageContext.request.servletPath.contains('signup') ? 'active' : ''}"
       href="signup">
      Add User
    </a>
  </div>

  <div class="nav-divider"></div>

  <%-- Logout --%>
  <a class="nav-item danger" href="login">
    <span class="nav-icon"><i class="bi bi-box-arrow-right"></i></span>
    Logout
  </a>

</nav>
