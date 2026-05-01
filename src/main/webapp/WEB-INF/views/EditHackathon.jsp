<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
<title>Edit Hackathon</title>
<jsp:include page="AdminCSS.jsp"/>
</head>
<body>

<jsp:include page="AdminHeader.jsp"/>
<jsp:include page="AdminLeftSidebar.jsp"/>

<div class="main-content">
    <h2 class="page-title">Edit Hackathon</h2>
    <p class="page-subtitle">Update hackathon information.</p>

    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <div class="card" style="border:none; border-radius:20px; box-shadow:0 10px 24px rgba(0,0,0,0.06);">
        <div class="card-body p-4">

            <form action="updateHackathon" method="post">
                <input type="hidden" name="hackathonId" value="${hackathon.hackathonId}"/>
                <input type="hidden" name="leaderboardPublished" value="${hackathon.leaderboardPublished}"/>

                <div class="mb-3">
                    <label class="form-label fw-bold">Hackathon Title</label>
                    <input type="text" name="title" value="${hackathon.title}" class="form-control" required/>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Short Description</label>
                    <textarea name="description" class="form-control" rows="3">${hackathon.description}</textarea>
                </div>

                <div class="row">
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-bold">Status</label>
                        <select name="status" class="form-control" required>
                            <option value="">-- Select Status --</option>
                            <option value="UPCOMING"  ${hackathon.status == 'UPCOMING'  ? 'selected' : ''}>Upcoming</option>
                            <option value="ONGOING"   ${hackathon.status == 'ONGOING'   ? 'selected' : ''}>Ongoing</option>
                            <option value="COMPLETED" ${hackathon.status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                        </select>
                    </div>

                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-bold">Event Type</label>
                        <select name="eventType" class="form-control" required>
                            <option value="">-- Select Event Type --</option>
                            <option value="ONLINE"  ${hackathon.eventType == 'ONLINE'  ? 'selected' : ''}>Online</option>
                            <option value="OFFLINE" ${hackathon.eventType == 'OFFLINE' ? 'selected' : ''}>Offline</option>
                            <option value="HYBRID"  ${hackathon.eventType == 'HYBRID'  ? 'selected' : ''}>Hybrid</option>
                        </select>
                    </div>

                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-bold">Payment</label>
                        <select name="payment" class="form-control" required>
                            <option value="">-- Select Payment --</option>
                            <option value="FREE" ${hackathon.payment == 'FREE' ? 'selected' : ''}>Free</option>
                            <option value="PAID" ${hackathon.payment == 'PAID' ? 'selected' : ''}>Paid</option>
                        </select>
                    </div>

                    <%-- CATEGORY LOADED FROM DATABASE, current value pre-selected --%>
                    <div class="col-md-3 mb-3">
                        <label class="form-label fw-bold">Category</label>
                        <select name="category" class="form-control">
                            <option value="">-- Select Category --</option>
                            <c:forEach var="cat" items="${categoryList}">
                                <option value="${cat.categoryName}"
                                    ${hackathon.category == cat.categoryName ? 'selected' : ''}>
                                    ${cat.categoryName}
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Minimum Team Size</label>
                        <input type="number" name="minTeamSize" value="${hackathon.minTeamSize}" class="form-control" min="1" required/>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Maximum Team Size</label>
                        <input type="number" name="maxTeamSize" value="${hackathon.maxTeamSize}" class="form-control" min="1" required/>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Location</label>
                    <input type="text" name="location" value="${hackathon.location}" class="form-control"/>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">User Type</label>
                    <select class="form-control" name="userTypeId" required>
                        <option value="">-- Select User Type --</option>
                        <c:forEach var="u" items="${allUserType}">
                            <option value="${u.userTypeId}"
                                ${hackathon.userTypeId == u.userTypeId ? 'selected' : ''}>
                                ${u.userType}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Registration Start Date</label>
                        <input type="date" name="registrationStartDate" value="${hackathon.registrationStartDate}" class="form-control" required/>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label fw-bold">Registration End Date</label>
                        <input type="date" name="registrationEndDate" value="${hackathon.registrationEndDate}" class="form-control" required/>
                    </div>
                </div>

                <div class="d-flex gap-2 mt-3">
                    <button type="submit" class="btn btn-primary px-4">Update Hackathon</button>
                    <a href="ListHackathon" class="btn btn-secondary px-4">Cancel</a>
                </div>
            </form>

        </div>
    </div>
</div>

<jsp:include page="AdminFooter.jsp"/>

</body>
</html>
