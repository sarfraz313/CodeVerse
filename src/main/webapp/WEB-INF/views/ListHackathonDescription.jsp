<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>Hackathon Description</title>
<jsp:include page="AdminCSS.jsp"/>
</head>
<body>

<jsp:include page="AdminHeader.jsp"/>
<jsp:include page="AdminLeftSidebar.jsp"/>

<div class="main-content">
    <h2 class="page-title">Hackathon Description</h2>

    <div class="card p-4">
        <div class="d-flex justify-content-between mb-3">
            <h5>All Descriptions</h5>
            <a href="NewHackathonDescription?hackathonId=${hackathonId}" class="btn btn-success">New</a>
        </div>

        <table class="table table-bordered">
            <tr>
                <th>#</th>
                <th>Hackathon ID</th>
                <th>Description</th>
                <th>Action</th>
            </tr>

            <c:forEach var="d" items="${descriptionList}" varStatus="i">
                <tr>
                    <td>${i.count}</td>
                    <td>${d.hackathonId}</td>
                    <td>${d.hackathonDetails}</td>
                    <td>
                        <a href="EditHackathonDescription?hackathonDescriptionId=${d.hackathonDescriptionId}" class="btn btn-warning btn-sm">Edit</a>
                        <a href="DeleteHackathonDescription?hackathonDescriptionId=${d.hackathonDescriptionId}&hackathonId=${d.hackathonId}" class="btn btn-danger btn-sm">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</div>

<jsp:include page="AdminFooter.jsp"/>

</body>
</html>