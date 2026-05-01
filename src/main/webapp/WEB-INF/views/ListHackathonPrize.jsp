<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>Hackathon Prize</title>
<jsp:include page="AdminCSS.jsp"/>
</head>
<body>

<jsp:include page="AdminHeader.jsp"/>
<jsp:include page="AdminLeftSidebar.jsp"/>

<div class="main-content">
    <h2 class="page-title">Hackathon Prize</h2>

    <div class="card p-4">
        <div class="d-flex justify-content-between mb-3">
            <h5>All Prizes</h5>
            <a href="newHackathonPrize?hackathonId=${hackathonId}" class="btn btn-success">New</a>
        </div>

        <table class="table table-bordered">
            <tr>
                <th>#</th>
                <th>Title</th>
                <th>Description</th>
                <th>Action</th>
            </tr>

            <c:forEach var="p" items="${prizeList}" varStatus="i">
                <tr>
                    <td>${i.count}</td>
                    <td>${p.prizeTitle}</td>
                    <td>${p.prizeDescription}</td>
                    <td>
                        <a href="editHackathonPrize?hackathonPrizeId=${p.hackathonPrizeId}" class="btn btn-warning btn-sm">Edit</a>
                        <a href="deleteHackathonPrize?hackathonPrizeId=${p.hackathonPrizeId}&hackathonId=${p.hackathonId}" class="btn btn-danger btn-sm">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </div>
</div>

<jsp:include page="AdminFooter.jsp"/>

</body>
</html>