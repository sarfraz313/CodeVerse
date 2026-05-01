<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>New Hackathon</title>
    <jsp:include page="AdminCSS.jsp"></jsp:include>
</head>
<body>

    <jsp:include page="AdminHeader.jsp"></jsp:include>
    <jsp:include page="AdminLeftSidebar.jsp"></jsp:include>

    <div class="main-content">
        <h2 class="page-title">New Hackathon</h2>
        <p class="page-subtitle">Add complete hackathon details here.</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <div class="card" style="border:none; border-radius:20px; box-shadow:0 10px 24px rgba(0,0,0,0.06);">
            <div class="card-body p-4">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="mb-0 fw-bold">Add New Hackathon</h5>
                    <a href="ListHackathon" class="text-decoration-none">View all</a>
                </div>

                <form action="saveHackathon" method="post">
                    <input type="hidden" name="leaderboardPublished" value="false"/>

                    <div class="mb-3">
                        <label class="form-label">Hackathon Title</label>
                        <input type="text" class="form-control" name="title" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Short Description</label>
                        <textarea class="form-control" name="description" rows="3" placeholder="Short summary about hackathon"></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Hackathon Details (HTML)</label>
                        <textarea class="form-control" name="hackathonDetails" rows="6" placeholder="<p>Full hackathon details...</p>" required></textarea>
                    </div>

                    <div class="row">
                        <div class="col-md-3 mb-3">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-control" required>
                                <option value="">-- Select Status --</option>
                                <option value="UPCOMING">Upcoming</option>
                                <option value="ONGOING">Ongoing</option>
                                <option value="COMPLETED">Completed</option>
                            </select>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="form-label">Event Type</label>
                            <select name="eventType" class="form-control" required>
                                <option value="">-- Select Event Type --</option>
                                <option value="ONLINE">Online</option>
                                <option value="OFFLINE">Offline</option>
                                <option value="HYBRID">Hybrid</option>
                            </select>
                        </div>

                        <div class="col-md-3 mb-3">
                            <label class="form-label">Payment</label>
                            <select name="payment" class="form-control" required>
                                <option value="">-- Select Payment Type --</option>
                                <option value="FREE">Free</option>
                                <option value="PAID">Paid</option>
                            </select>
                        </div>

                        <%-- CATEGORY LOADED FROM DATABASE --%>
                        <div class="col-md-3 mb-3">
                            <label class="form-label">Category</label>
                            <select name="category" class="form-control" required>
                                <option value="">-- Select Category --</option>
                                <c:forEach var="cat" items="${categoryList}">
                                    <option value="${cat.categoryName}">${cat.categoryName}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Minimum Team Size</label>
                            <input type="number" class="form-control" name="minTeamSize" min="1" required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Maximum Team Size</label>
                            <input type="number" class="form-control" name="maxTeamSize" min="1" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Location</label>
                        <input type="text" class="form-control" name="location" placeholder="City, Country or 'Online'">
                    </div>

                    <div class="mb-3">
                        <label class="form-label">User Type</label>
                        <select class="form-control" name="userTypeId" required>
                            <option value="">-- Select User Type --</option>
                            <c:forEach var="u" items="${allUserType}">
                                <option value="${u.userTypeId}">${u.userType}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Registration Start Date</label>
                            <input type="date" class="form-control" name="registrationStartDate" required>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Registration End Date</label>
                            <input type="date" class="form-control" name="registrationEndDate" required>
                        </div>
                    </div>

                    <hr class="my-4">
                    <h5 class="fw-bold mb-3">Prize Details</h5>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Prize 1 Title <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="prizeTitle1" placeholder="First Prize" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Prize 1 Description <span class="text-danger">*</span></label>
                            <textarea class="form-control" name="prizeDescription1" rows="2" placeholder="Prize 1 details" required></textarea>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Prize 2 Title (Optional)</label>
                            <input type="text" class="form-control" name="prizeTitle2" placeholder="Second Prize">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Prize 2 Description (Optional)</label>
                            <textarea class="form-control" name="prizeDescription2" rows="2" placeholder="Prize 2 details"></textarea>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Prize 3 Title (Optional)</label>
                            <input type="text" class="form-control" name="prizeTitle3" placeholder="Third Prize">
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Prize 3 Description (Optional)</label>
                            <textarea class="form-control" name="prizeDescription3" rows="2" placeholder="Prize 3 details"></textarea>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <button type="submit" class="btn btn-primary px-5">Save Hackathon</button>
                        <a href="ListHackathon" class="btn btn-secondary px-4 ms-2">Cancel</a>
                    </div>
                </form>
            </div>
        </div>

        <jsp:include page="AdminFooter.jsp"></jsp:include>
    </div>

</body>
</html>
