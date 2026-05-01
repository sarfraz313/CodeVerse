<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>Manage Judges</title>
<jsp:include page="AdminCSS.jsp"/>
</head>
<body>

<jsp:include page="AdminHeader.jsp"/>
<jsp:include page="AdminLeftSidebar.jsp"/>

<div class="main-content">
    <h2>Manage Judges</h2>

    <div class="card p-4">
        <h5>Available Judges</h5>

        <c:forEach var="j" items="${availableJudges}">
            <p>
                ${j.firstName} ${j.lastName}
                <a href="assignJudge?userId=${j.userId}&hackathonId=${hackathon.hackathonId}" class="btn btn-success btn-sm">Assign</a>
            </p>
        </c:forEach>

        <hr>

        <h5>Assigned Judges</h5>

        <c:forEach var="a" items="${assignedJudges}">
            <p>
                ${judgeMap[a.userId].firstName}
                <a href="removeJudge?userId=${a.userId}&hackathonId=${hackathon.hackathonId}" class="btn btn-danger btn-sm">Remove</a>
            </p>
        </c:forEach>

    </div>
</div>

<jsp:include page="AdminFooter.jsp"/>

</body>
</html>