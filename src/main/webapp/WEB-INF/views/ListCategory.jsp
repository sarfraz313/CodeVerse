<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>List Category — CodeVerse</title>
    <jsp:include page="AdminCSS.jsp"></jsp:include>
</head>
<body>

    <jsp:include page="AdminHeader.jsp"></jsp:include>
    <jsp:include page="AdminLeftSidebar.jsp"></jsp:include>

    <div class="main-content">

        <h2 class="page-title">Categories</h2>
        <p class="page-subtitle">Manage all hackathon categories from here.</p>

        <%-- Success messages --%>
        <c:if test="${success == 'saved'}">
            <div class="alert alert-success">✅ Category saved successfully!</div>
        </c:if>
        <c:if test="${success == 'updated'}">
            <div class="alert alert-success">✅ Category updated successfully!</div>
        </c:if>

        <div class="card">
            <div class="card-body p-4">

                <%-- Header row --%>
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div>
                        <h5 class="fw-bold mb-0" style="font-size:1rem;">All Categories</h5>
                        <span style="font-size:.8rem;color:var(--text-muted);">
                            ${categoryList.size()} total
                        </span>
                    </div>
                    <a href="NewCategory" class="btn btn-primary">
                        ➕ New Category
                    </a>
                </div>

                <%-- Empty state --%>
                <c:if test="${empty categoryList}">
                    <div style="text-align:center;padding:60px 20px;color:var(--text-muted);">
                        <div style="font-size:3rem;margin-bottom:12px;">📁</div>
                        <p style="font-size:1rem;font-weight:600;margin-bottom:6px;">No categories yet</p>
                        <p style="font-size:.875rem;margin-bottom:20px;">
                            Create your first category to get started.
                        </p>
                        <a href="NewCategory" class="btn btn-primary">➕ Add First Category</a>
                    </div>
                </c:if>

                <%-- Table --%>
                <c:if test="${not empty categoryList}">
                    <div class="table-responsive">
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th style="width:60px;">#</th>
                                    <th>Category Name</th>
                                    <th style="width:120px;">Status</th>
                                    <th style="width:160px;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="cat" items="${categoryList}" varStatus="i">
                                    <tr>
                                        <td style="color:var(--text-muted);font-size:.8rem;">
                                            ${i.index + 1}
                                        </td>

                                        <td>
                                            <div style="display:flex;align-items:center;gap:10px;">
                                                <%-- Color dot icon --%>
                                                <div style="width:34px;height:34px;border-radius:9px;
                                                            background:var(--primary-light);
                                                            display:flex;align-items:center;
                                                            justify-content:center;
                                                            font-size:.85rem;flex-shrink:0;">
                                                    📁
                                                </div>
                                                <span style="font-weight:600;">
                                                    ${cat.categoryName}
                                                </span>
                                            </div>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${cat.active}">
                                                    <span class="badge bg-success">
                                                        ● Active
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-danger">
                                                        ● Inactive
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <div style="display:flex;gap:6px;">
                                                <a href="editCategory?categoryId=${cat.categoryId}"
                                                   class="btn btn-sm btn-warning">
                                                    ✏️ Edit
                                                </a>
                                                <a href="deleteCategory?id=${cat.categoryId}"
                                                   class="btn btn-sm btn-danger"
                                                   onclick="return confirm('Delete \'${cat.categoryName}\'? This cannot be undone.')">
                                                    🗑️ Delete
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <%-- Footer summary --%>
                    <div style="margin-top:16px;padding-top:16px;border-top:1px solid var(--border);
                                display:flex;gap:20px;font-size:.8rem;color:var(--text-muted);">
                        <span>
                            ✅ Active:
                            <strong style="color:var(--text);">
                                <c:set var="activeCount" value="0"/>
                                <c:forEach var="cat" items="${categoryList}">
                                    <c:if test="${cat.active}">
                                        <c:set var="activeCount" value="${activeCount + 1}"/>
                                    </c:if>
                                </c:forEach>
                                ${activeCount}
                            </strong>
                        </span>
                        <span>
                            ❌ Inactive:
                            <strong style="color:var(--text);">
                                ${categoryList.size() - activeCount}
                            </strong>
                        </span>
                    </div>
                </c:if>

            </div>
        </div>

        <jsp:include page="AdminFooter.jsp"></jsp:include>
    </div>

</body>
</html>
