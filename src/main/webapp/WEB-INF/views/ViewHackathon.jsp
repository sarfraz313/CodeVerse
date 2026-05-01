<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>View Hackathon</title>
    <jsp:include page="AdminCSS.jsp"></jsp:include>

    <style>
        .detail-label {
            font-weight: 600;
            color: #555;
            width: 200px;
        }

        .detail-value {
            color: #222;
        }

        .section-heading {
            font-size: 16px;
            font-weight: 700;
            color: #333;
            border-left: 4px solid #007bff;
            padding-left: 10px;
            margin: 24px 0 14px;
        }

        .html-box {
            background: #f8f9fa;
            padding: 14px;
            border-radius: 8px;
            border: 1px solid #e5e7eb;
        }

        .judge-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 12px;
        }

        .judge-card {
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            padding: 12px;
            display: flex;
            align-items: center;
            gap: 10px;
            background: #fff;
        }

        .judge-avatar {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #e2e8f0;
        }

        .judge-name {
            font-weight: 600;
            font-size: 14px;
        }

        .judge-email {
            font-size: 12px;
            color: #64748b;
        }

        .category-pill {
            background: #e9ecef;
            color: #495057;
            padding: 3px 12px;
            border-radius: 20px;
            font-size: 13px;
            display: inline-block;
        }

        .status-pill {
            padding: 3px 12px;
            border-radius: 20px;
            font-size: 13px;
            display: inline-block;
            color: white;
        }

        .status-UPCOMING  { background: #17a2b8; }
        .status-ONGOING   { background: #28a745; }
        .status-COMPLETED { background: #6c757d; }

        .payment-pill {
            padding: 3px 12px;
            border-radius: 20px;
            font-size: 13px;
            display: inline-block;
            color: white;
        }

        .payment-FREE { background: #28a745; }
        .payment-PAID { background: #dc3545; }

        .view-card {
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 24px rgba(0,0,0,0.06);
            background: white;
        }
    </style>
</head>

<body>

    <jsp:include page="AdminHeader.jsp"></jsp:include>
    <jsp:include page="AdminLeftSidebar.jsp"></jsp:include>

    <div class="main-content">
        <h2 class="page-title">View Hackathon</h2>
        <p class="page-subtitle">Full details of the selected hackathon.</p>

        <div class="card view-card">
            <div class="card-body p-4">

                <%-- ======================== BASIC INFO ======================== --%>
                <div class="section-heading">Basic Information</div>

                <table class="table table-borderless">
                    <tr>
                        <td class="detail-label">Hackathon ID</td>
                        <td class="detail-value">${hackathon.hackathonId}</td>
                    </tr>
                    <tr>
                        <td class="detail-label">Title</td>
                        <td class="detail-value"><strong>${hackathon.title}</strong></td>
                    </tr>
                    <tr>
                        <td class="detail-label">Short Description</td>
                        <td class="detail-value">
                            <c:choose>
                                <c:when test="${not empty hackathon.description}">${hackathon.description}</c:when>
                                <c:otherwise><span class="text-muted">Not provided</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr>
                        <td class="detail-label">Category</td>
                        <td class="detail-value">
                            <c:choose>
                                <c:when test="${not empty hackathon.category}">
                                    <span class="category-pill">${hackathon.category}</span>
                                </c:when>
                                <c:otherwise><span class="text-muted">Not specified</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr>
                        <td class="detail-label">Status</td>
                        <td class="detail-value">
                            <span class="status-pill status-${hackathon.status}">${hackathon.status}</span>
                        </td>
                    </tr>
                    <tr>
                        <td class="detail-label">Event Type</td>
                        <td class="detail-value">${hackathon.eventType}</td>
                    </tr>
                    <tr>
                        <td class="detail-label">Payment</td>
                        <td class="detail-value">
                            <span class="payment-pill payment-${hackathon.payment}">${hackathon.payment}</span>
                        </td>
                    </tr>
                    <tr>
                        <td class="detail-label">Team Size</td>
                        <td class="detail-value">${hackathon.minTeamSize} – ${hackathon.maxTeamSize} members</td>
                    </tr>
                    <tr>
                        <td class="detail-label">Location</td>
                        <td class="detail-value">
                            <c:choose>
                                <c:when test="${not empty hackathon.location}">${hackathon.location}</c:when>
                                <c:otherwise><span class="text-muted">Not specified</span></c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr>
                        <td class="detail-label">User Type ID</td>
                        <td class="detail-value">${hackathon.userTypeId}</td>
                    </tr>
                    <tr>
                        <td class="detail-label">Registration Start</td>
                        <td class="detail-value">${hackathon.registrationStartDate}</td>
                    </tr>
                    <tr>
                        <td class="detail-label">Registration End</td>
                        <td class="detail-value">${hackathon.registrationEndDate}</td>
                    </tr>
                    <tr>
                        <td class="detail-label">Leaderboard</td>
                        <td class="detail-value">
                            <c:choose>
                                <c:when test="${hackathon.leaderboardPublished}">
                                    <span class="badge bg-success">Published</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-secondary">Draft</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                    <tr>
                        <td class="detail-label">Created At</td>
                        <td class="detail-value">${hackathon.createdAt}</td>
                    </tr>
                </table>

                <%-- ======================== HACKATHON DETAILS HTML ======================== --%>
                <div class="section-heading">Hackathon Details</div>
                <div class="html-box">
                    <c:choose>
                        <c:when test="${not empty hackathonDescription}">
                            <c:out value="${hackathonDescription.hackathonDetails}" escapeXml="false" />
                        </c:when>
                        <c:otherwise>
                            <span class="text-muted">No detailed description added yet.</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <%-- ======================== PRIZES ======================== --%>
                <div class="section-heading">Prize Details</div>
                <c:choose>
                    <c:when test="${empty prizeList}">
                        <p class="text-muted">No prize details added.</p>
                    </c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table table-bordered">
                                <thead class="table-light">
                                    <tr>
                                        <th>#</th>
                                        <th>Prize Title</th>
                                        <th>Prize Description</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="p" items="${prizeList}" varStatus="i">
                                        <tr>
                                            <td>${i.count}</td>
                                            <td>${p.prizeTitle}</td>
                                            <td>${p.prizeDescription}</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>

                <%-- ======================== JUDGES ======================== --%>
                <div class="section-heading">Assigned Judges</div>
                <c:choose>
                    <c:when test="${empty judgeUsers}">
                        <p class="text-muted">No judges assigned yet.</p>
                    </c:when>
                    <c:otherwise>
                        <div class="judge-grid">
                            <c:forEach items="${judgeUsers}" var="j">
                                <div class="judge-card">
                                    <c:choose>
                                        <c:when test="${not empty j.profilePicURL}">
                                            <img src="${j.profilePicURL}" class="judge-avatar" alt="judge">
                                        </c:when>
                                        <c:otherwise>
                                            <img src="assets/images/faces/dummy.jpg" class="judge-avatar" alt="judge">
                                        </c:otherwise>
                                    </c:choose>
                                    <div>
                                        <div class="judge-name">${j.firstName} ${j.lastName}</div>
                                        <div class="judge-email">${j.email}</div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>

                <%-- ======================== ACTION BUTTONS ======================== --%>
                <div class="d-flex justify-content-end gap-2 mt-4 pt-3 border-top">
                    <a href="ListHackathon" class="btn btn-secondary px-4">Back</a>
                    <a href="editHackathon?hackathonId=${hackathon.hackathonId}" class="btn btn-warning px-4">Edit</a>
                </div>

            </div>
        </div>

        <jsp:include page="AdminFooter.jsp"></jsp:include>
    </div>

</body>
</html>
