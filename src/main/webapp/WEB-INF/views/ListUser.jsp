<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <title>User List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">

    <div class="card shadow">
        <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
            <h3 class="mb-0">User List</h3>
            <a href="signup" class="btn btn-light btn-sm">+ Add User</a>
        </div>

        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-hover table-bordered align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>ID</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Role</th>
                            <th>User Type</th>
                            <th>Status</th>
                            <th width="320">Actions</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach items="${userList}" var="u">
                            <tr>
                                <td>${u.userId}</td>
                                <td>${u.firstName} ${u.lastName}</td>
                                <td>${u.email}</td>

                                <td>
                                    <c:choose>
                                        <c:when test="${u.role eq 'admin'}">
                                            <span class="badge bg-danger">Admin</span>
                                        </c:when>
                                        <c:when test="${u.role eq 'judge'}">
                                            <span class="badge bg-warning text-dark">Judge</span>
                                        </c:when>
                                        <c:when test="${u.role eq 'participant'}">
                                            <span class="badge bg-info text-dark">Participant</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary">${u.role}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${not empty u.userDetail and not empty u.userDetail.userTypeId}">
                                            <c:set var="foundType" value="${false}" />

                                            <c:forEach items="${userTypeList}" var="ut">
                                                <c:if test="${ut.userTypeId eq u.userDetail.userTypeId}">
                                                    ${ut.userType}
                                                    <c:set var="foundType" value="${true}" />
                                                </c:if>
                                            </c:forEach>

                                            <c:if test="${foundType eq false}">
                                                <span class="text-muted">No User Type</span>
                                            </c:if>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">No User Type</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>
                                    <span class="badge ${u.active ? 'bg-success' : 'bg-secondary'}">
                                        ${u.active ? 'Active' : 'Inactive'}
                                    </span>
                                </td>

                                <td>
                                    <a href="viewUser?userId=${u.userId}" class="btn btn-sm btn-outline-primary mb-1">View</a>
                                    <a href="deleteUser?userId=${u.userId}"
                                       class="btn btn-sm btn-outline-danger mb-1"
                                       onclick="return confirm('Delete this user?')">Delete</a>

                                    <br>

                                    <c:if test="${u.role ne 'judge'}">
                                        <a href="makeJudge?userId=${u.userId}"
                                           class="btn btn-sm btn-warning mt-1">Make Judge</a>
                                    </c:if>

                                    <c:if test="${u.role ne 'admin'}">
                                        <a href="makeAdmin?userId=${u.userId}"
                                           class="btn btn-sm btn-danger mt-1">Make Admin</a>
                                    </c:if>

                                    <c:if test="${u.role ne 'participant'}">
                                        <a href="makeParticipant?userId=${u.userId}"
                                           class="btn btn-sm btn-info text-dark mt-1">Make Participant</a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>

                </table>
            </div>
        </div>
    </div>

</body>
</html>