<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<header class="cv-admin-header">

  <%-- Brand --%>
  <a class="brand" href="admin-Dashboard">
    <div class="logo-dot">CV</div>
    Code<span>Verse</span>
  </a>

  <%-- Right side --%>
  <div class="header-right">

    <%-- Admin badge / dropdown --%>
    <div class="dropdown">
      <div class="admin-badge" data-bs-toggle="dropdown" aria-expanded="false">
        <div class="av">AD</div>
        <span>Admin</span>
        <i class="bi bi-chevron-down ms-1" style="font-size:.65rem;color:rgba(255,255,255,.4);"></i>
      </div>
      <ul class="dropdown-menu dropdown-menu-end shadow-lg border-0 mt-2"
          style="border-radius:12px;padding:8px;min-width:180px;">
        <li>
          <a class="dropdown-item rounded-2 py-2" href="admin-Dashboard">
            <i class="bi bi-grid me-2 text-primary"></i> Dashboard
          </a>
        </li>
        <li>
          <a class="dropdown-item rounded-2 py-2" href="ListUser">
            <i class="bi bi-people me-2 text-primary"></i> Users
          </a>
        </li>
        <li><hr class="dropdown-divider my-1"></li>
        <li>
          <a class="dropdown-item rounded-2 py-2 text-danger" href="login">
            <i class="bi bi-box-arrow-right me-2"></i> Logout
          </a>
        </li>
      </ul>
    </div>

  </div>
</header>
