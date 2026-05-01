<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Hackathon Description</title>
<jsp:include page="AdminCSS.jsp"/>

<style>
    .form-card {
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.08);
    }
</style>

</head>
<body>

<jsp:include page="AdminHeader.jsp"/>
<jsp:include page="AdminLeftSidebar.jsp"/>

<div class="main-content">

    <h2 class="page-title">Edit Hackathon Description</h2>
    <p class="page-subtitle">Update hackathon details</p>

    <div class="card form-card p-4">

        <form action="saveHackathonDescription" method="post">

            <!-- Important hidden fields -->
            <input type="hidden" name="hackathonDescriptionId"
                   value="${description.hackathonDescriptionId}"/>

            <input type="hidden" name="hackathonId"
                   value="${description.hackathonId}"/>

            <div class="mb-3">
                <label class="form-label fw-bold">Hackathon Details</label>

                <textarea name="hackathonDetails"
                          class="form-control"
                          rows="6"
                          required>${description.hackathonDetails}</textarea>
            </div>

            <div class="mt-3">
                <button class="btn btn-primary">
                    Update
                </button>

                <a href="listHackathonDescription?hackathonId=${description.hackathonId}"
                   class="btn btn-secondary">
                    Cancel
                </a>
            </div>

        </form>

    </div>

</div>

<jsp:include page="AdminFooter.jsp"/>

</body>
</html>