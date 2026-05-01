<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>List Hackathon</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

<style>
.UPCOMING {
	background: #17a2b8;
	color: white;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 12px;
}

.ONGOING {
	background: #28a745;
	color: white;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 12px;
}

.COMPLETED, .COMPLETE {
	background: #6c757d;
	color: white;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 12px;
}

.FREE {
	background: #28a745;
	color: white;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 12px;
}

.PAID {
	background: #dc3545;
	color: white;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 12px;
}

.category-badge {
	background: #e9ecef;
	color: #495057;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 12px;
	display: inline-block;
}

.btn-add {
	background: #28a745;
	color: white;
}

.btn-edit {
	background: #ffc107;
	color: black;
}

.btn-delete {
	background: #dc3545;
	color: white;
}

.btn-view {
	background: #007bff;
	color: white;
}

.btn-publish {
	background: #20c997;
	color: white;
}

.btn-unpublish {
	background: #6c757d;
	color: white;
}

.hackathon-card {
	border: none;
	border-radius: 20px;
	box-shadow: 0 10px 24px rgba(0, 0, 0, 0.06);
	background: white;
}

.hackathon-table th, .hackathon-table td {
	vertical-align: middle;
	font-size: 13px;
}

.hackathon-actions {
	display: flex;
	flex-wrap: wrap;
	gap: 5px;
	min-width: 260px;
}

.hackathon-actions .btn {
	padding: 5px 9px;
	font-size: 12px;
	border: none;
}

@media ( max-width : 991.98px) {
	.hide-md {
		display: none;
	}
}

@media ( max-width : 767.98px) {
	.hide-sm {
		display: none;
	}
	.hackathon-actions {
		min-width: 200px;
	}
}
</style>
</head>
<body>

	<jsp:include page="AdminHeader.jsp"></jsp:include>
	<jsp:include page="AdminLeftSidebar.jsp"></jsp:include>

	<div class="main-content">
		<h2 class="page-title">List Hackathon</h2>
		<p class="page-subtitle">Manage all hackathons from here.</p>

		<div class="card hackathon-card">
			<div class="card-body p-4">
				<div class="d-flex justify-content-between align-items-center mb-3">
					<h5 class="mb-0 fw-bold">All Hackathons</h5>
					<a href="NewHackathon" class="btn btn-add">+ New</a>
				</div>

				<%-- Success messages --%>
				<c:if test="${success == 'saved'}">
					<div class="alert alert-success alert-dismissible fade show">
						Hackathon saved successfully!
						<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
					</div>
				</c:if>
				<c:if test="${success == 'updated'}">
					<div class="alert alert-success alert-dismissible fade show">
						Hackathon updated successfully!
						<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
					</div>
				</c:if>
				<c:if test="${success == 'leaderboardPublished'}">
					<div class="alert alert-success">Leaderboard published
						successfully.</div>
				</c:if>
				<c:if test="${success == 'leaderboardUnpublished'}">
					<div class="alert alert-info">Leaderboard unpublished
						successfully.</div>
				</c:if>

				<%-- Error messages --%>
				<c:if test="${not empty error}">
					<div class="alert alert-danger">${error}</div>
				</c:if>
				<c:if test="${error == 'leaderboardNeedsComplete'}">
					<div class="alert alert-danger">Complete the hackathon first,
						then publish leaderboard.</div>
				</c:if>

				<div class="table-responsive">
					<table class="table table-bordered table-hover hackathon-table">
						<thead class="table-light">
							<tr>
								<th>#</th>
								<th>Title</th>
								<th>Category</th>
								<th>Status</th>
								<th class="hide-md">Event Type</th>
								<th class="hide-sm">Payment</th>
								<th>Team Size</th>
								<th class="hide-md">Location</th>
								<th class="hide-sm">Registration Period</th>
								<th>Leaderboard</th>
								<th>Actions</th>
							</tr>
						</thead>

						<tbody>
							<c:choose>
								<c:when test="${empty allHackthon}">
									<tr>
										<td colspan="11" class="text-center text-muted py-4">No
											hackathons found. <a href="NewHackathon">Create one now.</a>
										</td>
									</tr>
								</c:when>

								<c:otherwise>
									<c:forEach var="h" items="${allHackthon}" varStatus="i">
										<tr>
											<td>${i.count}</td>

											<td><strong>${h.title}</strong></td>

											<td><c:if test="${not empty h.category}">
													<span class="category-badge">${h.category}</span>
												</c:if> <c:if test="${empty h.category}">
													<span class="text-muted">—</span>
												</c:if></td>

											<td><span class="${h.status}">${h.status}</span></td>

											<td class="hide-md">${h.eventType}</td>

											<td class="hide-sm"><span class="${h.payment}">${h.payment}</span>
											</td>

											<td>${h.minTeamSize}- ${h.maxTeamSize}</td>

											<td class="hide-md">${h.location}</td>

											<td class="hide-sm">${h.registrationStartDate} to
												${h.registrationEndDate}</td>

											<td><c:choose>
													<c:when test="${h.leaderboardPublished}">
														<span class="badge bg-success">Published</span>
													</c:when>
													<c:otherwise>
														<span class="badge bg-secondary">Draft</span>
													</c:otherwise>
												</c:choose></td>

											<td>
												<div class="hackathon-actions">
													<a
														href="ListHackathonDescription?hackathonId=${h.hackathonId}"
														class="btn btn-info text-white">Description</a> <a
														href="ListHackathonPrize?hackathonId=${h.hackathonId}"
														class="btn btn-primary">Prizes</a> <a
														href="ManageHackathonJudge?hackathonId=${h.hackathonId}"
														class="btn btn-secondary">Judges</a>

													<c:if
														test="${h.status == 'COMPLETED' || h.status == 'COMPLETE'}">
														<c:choose>
															<c:when test="${h.leaderboardPublished}">
																<a
																	href="toggleLeaderboardPublish?hackathonId=${h.hackathonId}"
																	class="btn btn-unpublish">Unpublish Board</a>
															</c:when>
															<c:otherwise>
																<a
																	href="toggleLeaderboardPublish?hackathonId=${h.hackathonId}"
																	class="btn btn-publish">Publish Board</a>
															</c:otherwise>
														</c:choose>
													</c:if>

													<a href="ViewHackathon?hackathonId=${h.hackathonId}"
														class="btn btn-view">View</a> <a
														href="editHackathon?hackathonId=${h.hackathonId}"
														class="btn btn-edit">Edit</a> <a
														href="deleteHackathon?hackathonId=${h.hackathonId}"
														class="btn btn-delete"
														onclick="return confirm('Are you sure you want to delete this hackathon?')">
														Delete </a>
												</div>
											</td>
										</tr>
									</c:forEach>
								</c:otherwise>
							</c:choose>
						</tbody>
					</table>
				</div>
			</div>
		</div>

		<jsp:include page="AdminFooter.jsp"></jsp:include>
	</div>

</body>
</html>
