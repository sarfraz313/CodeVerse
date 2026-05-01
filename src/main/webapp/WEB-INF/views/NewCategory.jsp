<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>New Category — CodeVerse</title>
    <jsp:include page="AdminCSS.jsp"></jsp:include>
</head>
<body>

    <jsp:include page="AdminHeader.jsp"></jsp:include>
    <jsp:include page="AdminLeftSidebar.jsp"></jsp:include>

    <div class="main-content">
        <h2 class="page-title">New Category</h2>
        <p class="page-subtitle">Add a new hackathon category.</p>

        <%-- Error messages from controller --%>
        <c:if test="${error == 'empty'}">
            <div class="alert alert-danger">
                ⚠️ Category name cannot be empty. Please enter a valid name.
            </div>
        </c:if>
        <c:if test="${error == 'duplicate'}">
            <div class="alert alert-danger">
                ⚠️ This category already exists. Please enter a different name.
            </div>
        </c:if>
        <c:if test="${success == 'saved'}">
            <div class="alert alert-success">
                ✅ Category saved successfully!
            </div>
        </c:if>

        <div class="card" style="max-width:520px;">
            <div class="card-body p-4">

                <h5 class="fw-bold mb-4" style="font-size:1rem;">
                    Category Details
                </h5>

                <form action="saveCategory" method="post"
                      onsubmit="return validateForm()">

                    <div class="mb-3">
                        <label class="form-label">
                            Category Name <span class="text-danger">*</span>
                        </label>
                        <input type="text"
                               name="categoryName"
                               id="categoryName"
                               class="form-control"
                               placeholder="e.g. Artificial Intelligence"
                               required
                               maxlength="100"
                               autocomplete="off">
                        <%-- Client-side error shown by JS --%>
                        <div id="nameError"
                             style="display:none;color:#ef4444;font-size:.8rem;margin-top:4px;">
                            ⚠️ Category name cannot be empty.
                        </div>
                        <div class="form-text" style="font-size:.78rem;">
                            Use a clear, descriptive name. Maximum 100 characters.
                        </div>
                    </div>

                    <div class="d-flex gap-2 mt-4">
                        <button type="submit" class="btn btn-primary px-4">
                            💾 Save Category
                        </button>
                        <a href="listCategory" class="btn btn-secondary px-4">
                            Cancel
                        </a>
                    </div>

                </form>
            </div>
        </div>

        <jsp:include page="AdminFooter.jsp"></jsp:include>
    </div>

    <script>
        // Extra client-side validation on top of HTML5 required
        function validateForm() {
            const val = document.getElementById('categoryName').value.trim();
            const err = document.getElementById('nameError');
            if (!val) {
                err.style.display = 'block';
                document.getElementById('categoryName').focus();
                return false; // stop form submission
            }
            err.style.display = 'none';
            return true;
        }

        // Clear error styling on input
        document.getElementById('categoryName').addEventListener('input', function() {
            document.getElementById('nameError').style.display = 'none';
        });
    </script>

</body>
</html>
