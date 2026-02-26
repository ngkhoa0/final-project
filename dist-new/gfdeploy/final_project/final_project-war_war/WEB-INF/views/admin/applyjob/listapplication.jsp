<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, mypack.Application" %>
<%
    List<Application> apps = (List<Application>) request.getAttribute("apps");
    String message = (String) request.getAttribute("message");
    String keyword = (String) request.getAttribute("keyword");
    int currentPage = (request.getAttribute("currentPage") != null) ? (Integer) request.getAttribute("currentPage") : 1;
    int totalPages = (request.getAttribute("totalPages") != null) ? (Integer) request.getAttribute("totalPages") : 1;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Application Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    
    <style>
        :root{
            --bg:#0b1220;
            --panel:#0f1b33;
            --card:#ffffff;
            --muted:#8ea0c4;
            --line:rgba(255,255,255,.08);
            --primary:#4f46e5;
            --danger:#ef4444;
            --success:#22c55e;
            --warning:#f59e0b;
            --info:#06b6d4;
        }

        body{
            background:
                radial-gradient(1200px 700px at 20% -10%, rgba(79,70,229,.28), transparent 55%),
                radial-gradient(900px 500px at 80% 0%, rgba(6,182,212,.22), transparent 60%),
                linear-gradient(180deg, var(--bg), #070b14);
            min-height:100vh;
            color:#e6ecff;
            font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif;
        }

        .admin-wrap{
            display:flex;
            min-height:100vh;
        }
        
        .sidebar{
            width: 270px;
            background: rgba(15,27,51,.86);
            border-right: 1px solid var(--line);
            backdrop-filter: blur(10px);
            padding: 18px 14px;
            position: sticky;
            top:0;
            height:100vh;
        }
        
        .brand{
            display:flex;
            align-items:center;
            gap:10px;
            padding:10px 12px;
            border-radius:14px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
        }
        
        .brand .logo{
            width: 38px;
            height: 38px;
            border-radius: 12px;
            display:grid;
            place-items:center;
            background: linear-gradient(135deg, rgba(79,70,229,.9), rgba(6,182,212,.9));
            box-shadow: 0 14px 35px rgba(0,0,0,.35);
        }
        
        .brand .title{
            line-height: 1.1;
            font-weight: 800;
            letter-spacing: .2px;
        }
        
        .brand small{
            color: var(--muted);
            font-weight: 600;
        }

        .content{
            flex:1;
            padding: 22px 22px 28px;
        }

        .topbar{
            display:flex;
            gap:12px;
            align-items:center;
            justify-content:space-between;
            padding: 14px 16px;
            border-radius: 18px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
            backdrop-filter: blur(10px);
            box-shadow: 0 18px 55px rgba(0,0,0,.35);
        }
        
        .page-h h1{
            font-size: 18px;
            margin:0;
            font-weight: 900;
            letter-spacing:.2px;
        }
        
        .page-h .crumb{
            color: var(--muted);
            font-weight: 600;
            font-size: 12px;
        }

        .panel{
            margin-top: 14px;
            padding: 14px;
            border-radius: 18px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
            backdrop-filter: blur(10px);
        }

        .table-wrap{
            margin-top: 12px;
            border-radius: 18px;
            overflow: hidden;
            background: rgba(255,255,255,.96);
            box-shadow: 0 22px 70px rgba(0,0,0,.35);
        }

        table thead th{
            background: #0f1b33 !important;
            color: #e8efff !important;
            border: none !important;
            white-space: nowrap;
            font-size: 13px;
            letter-spacing: .2px;
        }
        
        table tbody td{
            color: #0b1220;
            vertical-align: middle;
        }

        .badge-status{
            font-weight: 800;
            border-radius: 999px;
            padding: 6px 10px;
            font-size: 12px;
        }

        .btn-icon{
            width: 36px;
            height: 36px;
            display:inline-grid;
            place-items:center;
            border-radius: 12px;
        }

        @media (max-width: 992px){
            .sidebar{
                display:none;
            }
        }
        /* ===== FILTER FORM - APPLY JOB ===== */
.panel form input[type="text"],
.panel form input[type="date"],
.panel form select {
    background: #ffffff !important;
    color: #0b1220 !important;
    border: 1px solid #d1d5db !important;
    border-radius: 10px;
    padding: 7px 10px;
    font-weight: 500;
}

/* Clearer placeholder */
.panel form input::placeholder {
    color: #9ca3af;
}

/* Nice focus */
.panel form input:focus,
.panel form select:focus {
    outline: none;
    border-color: #6366f1;
    box-shadow: 0 0 0 2px rgba(99,102,241,.25);
}

/* Filter button */
.panel form button {
    border-radius: 10px;
    font-weight: 600;
}

/* Cancel button */
.panel form button[type="button"] {
    background: #ef4444 !important;
    color: #fff !important;
    border: none;
}

.panel form button[type="button"]:hover {
    background: #dc2626 !important;
}

    </style>
</head>

<body>
    <div class="admin-wrap">
        <aside class="sidebar">
            <div class="brand">
                <div class="logo"><i class="fa-solid fa-briefcase"></i></div>
                <div>
                    <div class="title">Apply Job Admin</div>
                    <small>Application Management</small>
                </div>
            </div>

            <hr style="border-color: var(--line);">

            <div class="px-2">
                <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:900; letter-spacing:.3px;">
                    Quick actions
                </div>
                <div class="mt-2 d-grid gap-2">
                    <a class="btn btn-outline-light fw-bold" href="<%= request.getContextPath() %>/admin/dashboard" style="border-radius:14px;">
                        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </div>
        </aside>

        <main class="content">
            <div class="topbar">
                <div class="page-h">
                    <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                        <i class="fa-solid fa-file-lines"></i>
                    </div>
                    <div>
                        <h1>Application List</h1>
                        <div class="crumb">Admin / Apply Job Management</div>
                    </div>
                </div>
            </div>

            <% if (message != null && !message.isEmpty()) { %>
                <div class="alert alert-success mt-3 mb-0 d-flex align-items-center gap-2">
                    <i class="fa-solid fa-circle-check"></i>
                    <div><%= message %></div>
                </div>
            <% } %>

            <div class="panel">
                <!-- Search & filter form -->
<form method="get" action="<%= request.getContextPath() %>/admin/applyjob" style="margin-bottom: 16px;">
    <input type="text" name="keyword" value="<%= keyword != null ? keyword : "" %>" placeholder="Enter name or phone"/>

    <!-- Filter by job (enter title) -->
    <input type="text" name="jobTitle" value="<%= request.getParameter("jobTitle") != null ? request.getParameter("jobTitle") : "" %>" 
           placeholder="Enter job title"/>

    <!-- Filter by status -->
    <select name="status">
        <option value="">-- Status --</option>
        <option value="Pending" <%= "Pending".equalsIgnoreCase(request.getParameter("status")) ? "selected" : "" %>>Pending</option>
        <option value="Accepted" <%= "Accepted".equalsIgnoreCase(request.getParameter("status")) ? "selected" : "" %>>Accepted</option>
        <option value="Rejected" <%= "Rejected".equalsIgnoreCase(request.getParameter("status")) ? "selected" : "" %>>Rejected</option>
    </select>

    <button type="submit">🔍 Filter</button>
<button type="button" onclick="window.location.href='<%= request.getContextPath() %>/admin/applyjob'" 
            style="margin-left:10px; background-color:#f44336; color:white; border:none; padding:6px 12px; cursor:pointer;">
        ❌ Clear filters
    </button>
</form>
            </div>

            <div class="table-wrap">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                            <tr>
                                <th style="width:60px;">#</th>
                                <th>Candidate</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Job</th>
                                <th>CV</th>
                                <th>Submitted At</th>
                                <th>Status</th>
                                <th style="width:200px;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (apps != null && !apps.isEmpty()) {
                                int index = 1;
                                for (Application a : apps) {
                                    String statusClass = "text-bg-warning";
                                    if ("Accepted".equalsIgnoreCase(a.getStatus())) statusClass = "text-bg-success";
                                    else if ("Rejected".equalsIgnoreCase(a.getStatus())) statusClass = "text-bg-danger";
                            %>
                            <tr>
                                <td class="fw-bold"><%= index++ %></td>
                                <td class="fw-bold">
                                    <div class="d-flex align-items-center gap-2">
                                        <i class="fa-solid fa-user-tie text-primary"></i>
                                        <span><%= a.getFullName() %></span>
                                    </div>
                                </td>
                                <td><%= a.getEmail() %></td>
                                <td><%= a.getPhone() %></td>
                                <td><%= a.getJob() != null ? a.getJob().getTitle() : "-" %></td>
                                <td>
                                    <% String cvUrl = a.getCvUrl(); %>
                                    <% if (cvUrl != null && !cvUrl.isEmpty()) { %>
                                        <a href="<%= request.getContextPath() + "/" + cvUrl %>" target="_blank" class="btn btn-sm btn-outline-primary">
                                            <i class="fa-solid fa-file-pdf"></i> View
                                        </a>
                                    <% } else { %>
                                        <span class="text-muted">-</span>
                                    <% } %>
                                </td>
<td><%= a.getAppliedAt() != null ? new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(a.getAppliedAt()) : "-" %></td>
                                <td>
                                    <span class="badge badge-status <%= statusClass %>">
                                        <i class="fa-solid fa-tag"></i> <%= a.getStatus() %>
                                    </span>
                                </td>
                                <td class="text-nowrap">
                                    <form method="post" action="<%= request.getContextPath() %>/admin/applyjob" style="display:inline;">
                                        <input type="hidden" name="id" value="<%= a.getId() %>"/>
                                        <input type="hidden" name="action" value="accept"/>
                                        <button type="submit" class="btn btn-success btn-icon" title="Accept">
                                            <i class="fa-solid fa-check"></i>
                                        </button>
                                    </form>
                                    <form method="post" action="<%= request.getContextPath() %>/admin/applyjob" style="display:inline;">
                                        <input type="hidden" name="id" value="<%= a.getId() %>"/>
                                        <input type="hidden" name="action" value="reject"/>
                                        <button type="submit" class="btn btn-warning btn-icon" title="Reject">
                                            <i class="fa-solid fa-xmark"></i>
                                        </button>
                                    </form>
                                    <button type="button" class="btn btn-danger btn-icon" 
                                    onclick="showDeleteModal('<%= a.getId() %>');" title="Xóa">
                                    <i class="fa-solid fa-trash"></i>
                                     </button>
                                </td>
                            </tr>
                            <% }} else { %>
                            <tr>
                                <td colspan="9" class="text-center py-5 text-secondary">
                                    <i class="fa-regular fa-folder-open fa-lg"></i>
                                    <div class="mt-2 fw-bold">No applications found.</div>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="mt-3">
                <% if (totalPages > 1) { %>
                    <nav aria-label="pagination">
                        <ul class="pagination justify-content-center mb-0">
                            <% if (currentPage > 1) { %>
                                <li class="page-item">
<a class="page-link" href="<%= request.getContextPath() %>/admin/applyjob?page=<%= currentPage - 1 %><%= (keyword != null ? "&keyword=" + keyword : "") %>">
                                        <i class="fa-solid fa-arrow-left"></i> Previous
                                    </a>
                                </li>
                            <% } %>

                            <li class="page-item disabled">
                                <span class="page-link">
                                    Page <b><%= currentPage %></b> / <b><%= totalPages %></b>
                                </span>
                            </li>

                            <% if (currentPage < totalPages) { %>
                                <li class="page-item">
                                    <a class="page-link" href="<%= request.getContextPath() %>/admin/applyjob?page=<%= currentPage + 1 %><%= (keyword != null ? "&keyword=" + keyword : "") %>">
                                        Next <i class="fa-solid fa-arrow-right"></i>
                                    </a>
                                </li>
                            <% } %>
                        </ul>
                    </nav>
                <% } %>
            </div>
        </main>
    </div>
<!-- Modal xác nhận xóa -->
<div class="modal fade" id="confirmDeleteModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content" style="border-radius:18px; overflow:hidden;">
      <div class="modal-header" style="background:#0f1b33; color:#e8efff; border:none;">
        <h5 class="modal-title fw-bold">
          <i class="fa-solid fa-triangle-exclamation text-warning"></i> Confirm deletion
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body text-dark">
        <div class="fw-bold mb-1">Are you sure you want to delete this application?</div>
        <div class="text-secondary" id="deleteTitle"></div>
      </div>
      <div class="modal-footer" style="border:none;">
        <button type="button" class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal">Hủy</button>
        <form id="deleteForm" method="post" action="<%= request.getContextPath() %>/admin/applyjob">
            <input type="hidden" name="id" id="deleteId"/>
            <input type="hidden" name="action" value="delete"/>
            <button type="submit" class="btn btn-danger fw-bold">Xóa</button>
        </form>
      </div>
    </div>
  </div>
</div>
            <script>
function showDeleteModal(appId) {
    document.getElementById('deleteId').value = appId;
    var myModal = new bootstrap.Modal(document.getElementById('confirmDeleteModal'));
    myModal.show();
}
</script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
