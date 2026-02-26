<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>User Management - Admin Dashboard</title>

        <!-- Bootstrap 5 -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome 6 -->
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/user-list.css">

    </head>

    <body>
        <div class="admin-wrap">

            <!-- SIDEBAR -->
            <aside class="sidebar">
                <div class="brand">
                    <div class="logo"><i class="fa-solid fa-users"></i></div>
                    <div>
                        <div class="title">User Admin</div>
                        <small>User management</small>
                    </div>
                </div>

                <hr style="border-color: var(--line);">

                <div class="px-2">
                    <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:900; letter-spacing:.3px;">
                        Quick actions
                    </div>
                    <div class="mt-2 d-grid gap-2">
                        <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/dashboard" style="border-radius:14px;">
                            <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                        </a>
                        <button class="btn btn-light fw-bold" data-bs-toggle="modal" data-bs-target="#userCreateModal" style="border-radius:14px;">
                            <i class="fa-solid fa-circle-plus"></i> Add user
                        </button>
                    </div>
                </div>
            </aside>

            <!-- CONTENT -->
            <main class="content">

                <!-- TOPBAR -->
                <div class="topbar">
                    <div class="page-h">
                        <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                            <i class="fa-solid fa-users"></i>
                        </div>
                        <div>
                            <h1>User list</h1>
                            <div class="crumb">Admin / User Management / List</div>
                        </div>
                    </div>
                </div>

                <!-- SERVER MESSAGE -->
                <c:if test="${not empty message}">
                    <div class="alert mt-3 mb-0 d-flex align-items-center gap-2 ${message.contains('thành công') ? 'alert-success' : 'alert-danger'}" role="alert">
                        <i class="fa-solid ${message.contains('thành công') ? 'fa-circle-check' : 'fa-triangle-exclamation'}"></i>
                        <div class="fw-bold">${message}</div>
                        <button type="button" class="btn-close ms-auto" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- FILTER PANEL -->
                <div class="panel">
                    <form method="get" action="${pageContext.request.contextPath}/admin/user">
                        <div class="row g-3 align-items-end">
                            <!-- Filter by role -->
                            <div class="col-md-3">
                                <label class="form-label text-white fw-bold mb-2">
                                    <i class="fa-solid fa-filter"></i> Role
                                </label>
                                <select name="roleFilter" class="form-select">
                                    <option value="">-- All roles --</option>
                                    <option value="USER" ${param.roleFilter == 'USER' ? 'selected' : ''}>USER</option>
                                    <option value="ADMIN" ${param.roleFilter == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                                </select>
                            </div>

                            <!-- Sort by created date -->
                            <div class="col-md-3">
                                <label class="form-label text-white fw-bold mb-2">
                                    <i class="fa-solid fa-sort"></i> Sort by created date
                                </label>
                                <select name="dateSort" class="form-select">
                                    <option value="">-- Default --</option>
                                    <option value="newest" ${param.dateSort == 'newest' ? 'selected' : ''}>Newest</option>
                                    <option value="oldest" ${param.dateSort == 'oldest' ? 'selected' : ''}>Oldest</option>
                                </select>
                            </div>

                            <!-- Search by name/email -->
                            <div class="col-md-4">
                                <label class="form-label text-white fw-bold mb-2">
                                    <i class="fa-solid fa-magnifying-glass"></i> Search
                                </label>
                                <input type="text" name="keyword" class="form-control"
                                       placeholder="Name or email..."
                                       value="${param.keyword}">
                            </div>

                            <div class="col-md-2">
                                <button type="submit" class="btn btn-warning w-100 fw-bold">
                                    <i class="fa-solid fa-search"></i> Filter
                                </button>
                            </div>
                        </div>

                        <!-- Show active filters -->
                        <c:if test="${not empty param.roleFilter or not empty param.dateSort or not empty param.keyword}">
                            <div class="mt-3 d-flex gap-2 align-items-center flex-wrap">
                                <span class="text-white-50">Filtering:</span>
                                <c:if test="${not empty param.roleFilter}">
                                    <span class="badge bg-info">Role: ${param.roleFilter}</span>
                                </c:if>
                                <c:if test="${not empty param.dateSort}">
                                    <span class="badge bg-info">Date: ${param.dateSort == 'newest' ? 'Newest' : 'Oldest'}</span>
                                </c:if>
                                <c:if test="${not empty param.keyword}">
                                    <span class="badge bg-info">Keyword: "${param.keyword}"</span>
                                </c:if>
                                <a href="${pageContext.request.contextPath}/admin/user" class="badge bg-danger text-decoration-none">
                                    <i class="fa-solid fa-xmark"></i> Clear filters
                                </a>
                            </div>
                        </c:if>
                    </form>
                </div>

                <!-- Statistics -->
                <div class="panel">
                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                        <div class="fw-bold text-white-50">
                            Total users:
                            <span class="text-white">${not empty users ? users.size() : 0}</span>
                        </div>
                    </div>
                </div>

                <!-- TABLE -->
                <div class="table-wrap">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead>
                                <tr>
                                    <th style="width:60px;">#</th>
                                    <th>User</th>
                                    <th>Email</th>
                                    <th>Role</th>
                                    <th>Orders</th>
                                    <th>Created date</th>
                                    <th style="width:170px;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty users}">
                                        <c:forEach var="u" items="${users}" varStatus="loop">
                                            <c:set var="orderCount" value="${orderCountMap[u.userID]}" />
                                            <tr>
                                                <td class="fw-bold">${loop.index + 1}</td>

                                                <td class="fw-bold">
                                                    <div class="d-flex align-items-center gap-2">
                                                        <i class="fa-solid fa-user-tie text-primary"></i>
                                                        <span>${u.fullName}</span>
                                                    </div>
                                                </td>

                                                <td>
                                                    <i class="fa-regular fa-envelope text-secondary"></i> ${u.email}
                                                </td>

                                                <td>
                                                    <span class="badge badge-status text-bg-light border">
                                                        <i class="fa-solid fa-id-badge"></i> ${u.roleID.roleName}
                                                    </span>
                                                </td>

                                                <td>
                                                    <c:choose>
                                                        <c:when test="${orderCount > 0}">
                                                            <span class="badge bg-primary">
                                                                <i class="fa-solid fa-shopping-cart"></i> ${orderCount} order(s)
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-secondary">
                                                                <i class="fa-regular fa-circle"></i> None
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>

                                                <td>
                                                    <i class="fa-regular fa-clock text-secondary"></i>
                                                    <fmt:formatDate value="${u.createdAt}" pattern="dd/MM/yyyy"/>
                                                </td>

                                                <td class="text-nowrap">
                                                    <!-- DETAIL -->
                                                    <button class="btn btn-info btn-icon"
                                                            title="View details"
                                                            data-id="${u.userID}"
                                                            data-fullname="${u.fullName}"
                                                            data-email="${u.email}"
                                                            data-phone="${u.phone}"
                                                            data-role="${u.roleID.roleName}"
                                                            data-ordercount="${orderCount}"
                                                            data-created="<fmt:formatDate value='${u.createdAt}' pattern='dd/MM/yyyy HH:mm:ss'/>"
                                                            data-lastlogin="<c:choose><c:when test='${not empty u.lastLogin}'><fmt:formatDate value='${u.lastLogin}' pattern='dd/MM/yyyy HH:mm:ss'/></c:when><c:otherwise>Not logged in yet</c:otherwise></c:choose>"
                                                            onclick="showUserDetail(this)">
                                                        <i class="fa-solid fa-circle-info"></i>
                                                    </button>

                                                    <!-- EDIT -->
                                                    <button class="btn btn-primary btn-icon"
                                                            title="Edit"
                                                            onclick="showUserEdit(${u.userID}, '${u.fullName}', '${u.email}', '${u.phone}')">
                                                        <i class="fa-solid fa-pen-to-square"></i>
                                                    </button>

                                                    <!-- DELETE -->
                                                    <button class="btn btn-danger btn-icon"
                                                            title="Delete"
                                                            onclick="confirmDelete(${u.userID}, '${u.fullName}', '${u.roleID.roleName}', ${orderCount})">
                                                        <i class="fa-solid fa-trash"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="7" class="text-center py-5 text-secondary">
                                                <i class="fa-regular fa-folder-open fa-lg"></i>
                                                <div class="mt-2 fw-bold">No users found.</div>
                                            </td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- ========== MODALS ========== -->

                <!-- CREATE USER MODAL -->
                <div class="modal fade" id="userCreateModal" tabindex="-1">
                    <div class="modal-dialog">
                        <div class="modal-content" style="border-radius:18px; overflow:hidden;">
                            <form id="createUserForm" method="post"
                                  action="${pageContext.request.contextPath}/admin/user"
                                  novalidate>
                                <div class="modal-header" style="background:#0f1b33; color:#e8efff; border:none;">
                                    <h5 class="modal-title fw-bold">
                                        <i class="fa-solid fa-circle-plus text-warning me-2"></i>Add new user
                                    </h5>
                                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                </div>
                                <div class="modal-body">
                                    <input type="hidden" name="action" value="create">

                                    <c:if test="${not empty error}">
                                        <div class="alert alert-danger">${error}</div>
                                    </c:if>

                                    <div class="mb-3">
                                        <label class="fw-bold">Full name *</label>
                                        <input type="text" name="fullName" class="form-control" value="${oldFullName}">
                                        <span class="text-danger" id="createFullNameError"></span>
                                    </div>

                                    <div class="mb-3">
                                        <label class="fw-bold">Email *</label>
                                        <input type="email" name="email" class="form-control" value="${oldEmail}">
                                        <span class="text-danger" id="createEmailError"></span>
                                    </div>

                                    <div class="mb-3">
                                        <label class="fw-bold">Phone number</label>
                                        <input type="text" name="phone" class="form-control" value="${oldPhone}">
                                    </div>

                                    <div class="mb-3">
                                        <label class="fw-bold">Role *</label>
                                        <select name="roleName" class="form-select">
                                            <option value="">-- Select --</option>
                                            <option value="USER" ${oldRole=='USER'?'selected':''}>USER</option>
                                            <option value="ADMIN" ${oldRole=='ADMIN'?'selected':''}>ADMIN</option>
                                        </select>
                                        <span class="text-danger" id="createRoleError"></span>
                                    </div>
                                </div>
                                <div class="modal-footer" style="border:none;">
                                    <button class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal">
                                        <i class="fa-solid fa-xmark"></i> Cancel
                                    </button>
                                    <button type="submit" class="btn btn-warning fw-bold">
                                        <i class="fa-solid fa-check"></i> Create
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- USER DETAIL MODAL -->
                <div class="modal fade" id="userDetailModal" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content" style="border-radius:18px; overflow:hidden;">
                            <div class="modal-header" style="background:#0f1b33; color:#e8efff; border:none;">
                                <h5 class="modal-title fw-bold">
                                    <i class="fa-solid fa-id-card text-info me-2"></i>Detail profile
                                </h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                            </div>

                            <div class="modal-body p-4">
                                <div class="text-center mb-4">
                                    <div class="avatar-circle mx-auto" style="width: 70px; height: 70px; font-size: 1.75rem; background: linear-gradient(135deg, #667eea, #764ba2); color: white; display: grid; place-items: center; border-radius: 50%; font-weight: bold;" id="modalAvatar">U</div>
                                    <h5 class="mt-3 mb-1 fw-bold text-dark" id="detailFullName">Full Name</h5>
                                    <span class="badge text-bg-primary" id="detailRole">Role</span>
                                </div>

                                <div class="bg-light p-3 rounded-3">
                                    <div style="display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #dee2e6;">
                                        <span style="color: #6c757d;">ID:</span>
                                        <span class="text-secondary">#<span id="detailUserID"></span></span>
                                    </div>
                                    <div style="display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #dee2e6;">
                                        <span style="color: #6c757d;"><i class="fa-regular fa-envelope me-2"></i>Email:</span>
                                        <span id="detailEmail">...</span>
                                    </div>
                                    <div style="display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #dee2e6;">
                                        <span style="color: #6c757d;"><i class="fa-solid fa-phone me-2"></i>Phone:</span>
                                        <span id="detailPhone">...</span>
                                    </div>
                                    <div style="display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #dee2e6;">
                                        <span style="color: #6c757d;"><i class="fa-solid fa-shopping-cart me-2"></i>Orders:</span>
                                        <span id="detailOrderCount" class="fw-bold">0 order(s)</span>
                                    </div>
                                    <div style="display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px solid #dee2e6;">
                                        <span style="color: #6c757d;"><i class="fa-regular fa-clock me-2"></i>Created at:</span>
                                        <span id="detailCreatedAt">...</span>
                                    </div>
                                    <div style="display: flex; justify-content: space-between; padding: 8px 0;">
                                        <span style="color: #6c757d;"><i class="fa-solid fa-right-to-bracket me-2"></i>Last login:</span>
                                        <span class="text-success fw-bold" id="detailLastLogin">...</span>
                                    </div>
                                </div>
                            </div>

                            <div class="modal-footer bg-light border-top-0">
                                <button type="button" class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal" style="border-radius:14px;">
                                    <i class="fa-solid fa-xmark"></i> Close
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- EDIT USER MODAL -->
                <div class="modal fade" id="userEditModal" tabindex="-1">
                    <div class="modal-dialog">
                        <div class="modal-content" style="border-radius:18px; overflow:hidden;">
                            <form id="editUserForm" method="post"
                                  action="${pageContext.request.contextPath}/admin/user"
                                  novalidate>
                                <div class="modal-header" style="background:#0f1b33; color:#e8efff; border:none;">
                                    <h5 class="modal-title fw-bold">
                                        <i class="fa-solid fa-pen-to-square text-warning me-2"></i>Update user
                                    </h5>
                                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                                </div>

                                <div class="modal-body">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="userID" id="editUserID">

                                    <c:if test="${not empty error}">
                                        <div class="alert alert-danger">${error}</div>
                                    </c:if>

                                    <div class="mb-3">
                                        <label class="fw-bold">Full name *</label>
                                        <input type="text" name="fullName" id="editFullName" class="form-control">
                                        <span class="text-danger" id="editFullNameError"></span>
                                    </div>
                                    <div class="mb-3">
                                        <label class="fw-bold">Email *</label>
                                        <input type="email" name="email" id="editEmail" class="form-control">
                                        <span class="text-danger" id="editEmailError"></span>
                                    </div>
                                    <div class="mb-3">
                                        <label class="fw-bold">Phone number</label>
                                        <input type="text" name="phone" id="editPhone" class="form-control">
                                    </div>
                                </div>

                                <div class="modal-footer" style="border:none;">
                                    <button class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal">
                                        <i class="fa-solid fa-xmark"></i> Cancel
                                    </button>
                                    <button type="submit" class="btn btn-warning fw-bold">
                                        <i class="fa-solid fa-check"></i> Save
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- DELETE USER MODAL -->
                <div class="modal fade" id="deleteModal" tabindex="-1">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content" style="border-radius:18px; overflow:hidden;">
                            <div class="modal-header" style="background:#0f1b33; color:#e8efff; border:none;">
                                <h5 class="modal-title fw-bold">
                                    <i class="fa-solid fa-triangle-exclamation text-warning me-2"></i>Confirm delete
                                </h5>
                                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                            </div>
                            <div class="modal-body text-dark">
                                <div class="d-flex align-items-start gap-3">
                                    <div style="width:46px;height:46px;border-radius:16px;display:grid;place-items:center;background:rgba(239,68,68,.12);">
                                        <i class="fa-solid fa-trash-can text-danger fs-4"></i>
                                    </div>
                                    <div>
                                        <p class="mb-2 fw-bold">Are you sure you want to delete this user?</p>
                                        <div class="alert alert-warning text-center fw-bold mb-0" id="deleteUserNameDisplay">...</div>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer" style="border:none;">
                                <button class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal">
                                    <i class="fa-solid fa-xmark"></i> Cancel
                                </button>
                                <button class="btn btn-danger fw-bold" id="confirmDeleteBtn" onclick="submitDeleteForm()">
                                    <i class="fa-solid fa-trash"></i> Delete now
                                </button>
                            </div>
                        </div>
                    </div>
                </div>

                <form id="deleteUserForm" method="post" action="${pageContext.request.contextPath}/admin/user">
                    <input type="hidden" name="action" value="delete">
                    <input type="hidden" name="userID" id="inputDeleteUserId">
                </form>

                <!-- AUTO SHOW MODAL IF THERE IS AN ERROR FROM SERVER -->
                <c:if test="${showCreateModal}">
                    <script>
                        window.addEventListener("load", function () {
                            new bootstrap.Modal(document.getElementById('userCreateModal')).show();
                        });
                    </script>
                </c:if>

                <c:if test="${showEditModal}">
                    <script>
                        window.addEventListener("load", function () {
                            new bootstrap.Modal(document.getElementById('userEditModal')).show();
                            document.getElementById("editUserID").value = '${editUserId}';
                            document.getElementById("editFullName").value = '${editFullName}';
                            document.getElementById("editEmail").value = '${editEmail}';
                            document.getElementById("editPhone").value = '${editPhone}';
                        });
                    </script>
                </c:if>

            </main>
        </div>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script src="${pageContext.request.contextPath}/js/admin/user-list.js"></script>

    </body>
</html>
