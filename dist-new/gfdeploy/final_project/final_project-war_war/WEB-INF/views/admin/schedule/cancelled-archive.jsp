<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setTimeZone value="Asia/Ho_Chi_Minh"/>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Archive - Deleted Schedules</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    
    <style>
        :root{
            --bg:#0b1220;
            --panel:#0f1b33;
            --muted:#8ea0c4;
            --line:rgba(255,255,255,.08);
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
            width: 280px;
            background: rgba(15,27,51,.86);
            border-right: 1px solid var(--line);
            backdrop-filter: blur(10px);
            padding: 20px 16px;
            position: sticky;
            top:0;
            height:100vh;
            overflow-y:auto;
        }
        
        .brand{
            display:flex;
            align-items:center;
            gap:12px;
            padding:12px 14px;
            border-radius:16px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
        }
        
        .brand .logo{
            width: 42px;
            height: 42px;
            border-radius: 14px;
            display:grid;
            place-items:center;
            background: linear-gradient(135deg, rgba(79,70,229,.9), rgba(6,182,212,.9));
            box-shadow: 0 14px 35px rgba(0,0,0,.35);
        }
        
        .brand .title{
            line-height: 1.1;
            font-weight: 800;
            letter-spacing: .3px;
            font-size: 15px;
        }
        
        .brand small{
            color: var(--muted);
            font-weight: 600;
            font-size: 11px;
        }

        .content{
            flex:1;
            padding: 24px 24px 32px;
        }

        .topbar{
            display:flex;
            gap:14px;
            align-items:center;
            justify-content:space-between;
            padding: 16px 18px;
            border-radius: 20px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
            backdrop-filter: blur(10px);
            box-shadow: 0 18px 55px rgba(0,0,0,.35);
        }
        
        .page-h{
            display:flex;
            align-items:center;
            gap:14px;
        }
        
        .page-h h1{
            font-size: 19px;
            margin:0;
            font-weight: 900;
            letter-spacing:.3px;
        }
        
        .page-h .crumb{
            color: var(--muted);
            font-weight: 600;
            font-size: 12px;
        }

        .panel{
            margin-top: 16px;
            padding: 16px;
            border-radius: 20px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
            backdrop-filter: blur(10px);
        }

        .table-wrap{
            margin-top: 14px;
            border-radius: 20px;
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
            letter-spacing: .3px;
            font-weight: 700;
        }
        
        table tbody td{
            color: #0b1220;
            vertical-align: middle;
            font-size: 14px;
        }
        
        .btn-icon{
            width: 38px;
            height: 38px;
            display:inline-grid;
            place-items:center;
            border-radius: 14px;
        }

        .badge-protected {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            border: 1px solid rgba(255,255,255,.15);
            box-shadow: 0 4px 12px rgba(239,68,68,.35);
            padding: 6px 12px;
            font-size: 11px;
        }

        .badge-deletable {
            background: linear-gradient(135deg, #22c55e, #16a34a);
            border: 1px solid rgba(255,255,255,.15);
            padding: 6px 12px;
            font-size: 11px;
        }

        .badge-admin-deleted {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            border: 1px solid rgba(255,255,255,.15);
            padding: 6px 10px;
            font-size: 10px;
        }

        .badge-auto-archived {
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            border: 1px solid rgba(255,255,255,.15);
            padding: 6px 10px;
            font-size: 10px;
        }

        .stat-card {
            padding: 18px;
            border-radius: 18px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
            backdrop-filter: blur(10px);
        }

        .stat-card .num {
            font-size: 28px;
            font-weight: 900;
            letter-spacing: -.5px;
        }

        .stat-card .label {
            font-size: 12px;
            color: var(--muted);
            font-weight: 600;
        }
    </style>
</head>

<body>
    <div class="admin-wrap">
        
        <!-- SIDEBAR -->
        <aside class="sidebar">
            <div class="brand">
                <div class="logo"><i class="fa-solid fa-archive"></i></div>
                <div>
                    <div class="title">Archive</div>
                    <small>Schedule Archive</small>
                </div>
            </div>

            <hr style="border-color: var(--line); margin: 16px 0;">

            <!-- QUICK STATS -->
            <div class="px-2 mb-3">
                <div class="text-uppercase" style="font-size:11px; color:var(--muted); font-weight:900; letter-spacing:.5px; margin-bottom:10px;">
                    📊 ARCHIVE STATS
                </div>
                
                <div class="stat-card mb-2">
                    <div class="num text-primary">${cancelledSchedules.size()}</div>
                    <div class="label">Total schedules in archive</div>
                </div>

                <c:set var="protectedCount" value="0"/>
                <c:set var="deletableCount" value="0"/>
                <c:forEach var="sc" items="${cancelledSchedules}">
                    <c:if test="${hasOrdersMap[sc.scheduleID]}">
                        <c:set var="protectedCount" value="${protectedCount + 1}"/>
                    </c:if>
                    <c:if test="${!hasOrdersMap[sc.scheduleID]}">
                        <c:set var="deletableCount" value="${deletableCount + 1}"/>
                    </c:if>
                </c:forEach>

                <div class="row g-2">
                    <div class="col-6">
                        <div class="stat-card" style="background: rgba(239,68,68,.12);">
                            <div class="num text-danger" style="font-size:22px;">${protectedCount}</div>
                            <div class="label">🔒 Has orders</div>
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="stat-card" style="background: rgba(34,197,94,.12);">
                            <div class="num text-success" style="font-size:22px;">${deletableCount}</div>
                            <div class="label">✅ Deletable</div>
                        </div>
                    </div>
                </div>
            </div>

            <hr style="border-color: var(--line); margin: 16px 0;">

            <div class="px-2">
                <div class="text-uppercase" style="font-size:11px; color:var(--muted); font-weight:900; letter-spacing:.5px; margin-bottom:10px;">
                    🔗 QUICK ACTIONS
                </div>
                <div class="d-grid gap-2">
                    <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/schedule" style="border-radius:14px;">
                        <i class="fa-solid fa-arrow-left"></i> Back to schedule management
                    </a>
                </div>
            </div>
        </aside>

        <!-- CONTENT -->
        <main class="content">
            
            <div class="topbar">
                <div class="page-h">
                    <div class="d-none d-md-grid" style="place-items:center; width:48px; height:48px; border-radius:18px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                        <i class="fa-solid fa-archive fa-lg"></i>
                    </div>
                    <div>
                        <h1>🗄️ Archive - Deleted Schedules</h1>
                        <div class="crumb">Admin / Schedule / Archive</div>
                    </div>
                </div>
            </div>

            <!-- ALERTS -->
            <c:if test="${not empty param.success}">
                <div class="alert alert-success mt-3 mb-0 d-flex align-items-center gap-2" style="border-radius:16px;">
                    <i class="fa-solid fa-circle-check fa-lg"></i>
                    <div class="fw-bold">${param.success}</div>
                </div>
            </c:if>

            <c:if test="${not empty param.error}">
                <div class="alert alert-danger mt-3 mb-0 d-flex align-items-center gap-2" style="border-radius:16px;">
                    <i class="fa-solid fa-triangle-exclamation fa-lg"></i>
                    <div class="fw-bold">${param.error}</div>
                </div>
            </c:if>

            <!-- EXPLANATION PANEL -->
            <div class="panel">
                <div class="d-flex align-items-start gap-3">
                    <i class="fa-solid fa-circle-info text-info" style="font-size:22px;"></i>
                    <div class="text-white-50 fw-bold" style="font-size:13px; line-height:1.7;">
                        <div class="mb-2">
                            <i class="fa-solid fa-robot text-primary"></i> 
                            <b class="text-primary">Auto archived:</b> Schedules with status = "Cancelled" and past the showtime
                        </div>
                        <div class="mb-2">
                            <i class="fa-solid fa-user-gear text-warning"></i> 
                            <b class="text-warning">Manually deleted by admin:</b> Schedules proactively deleted by admin (no orders)
                        </div>
                        <div class="mb-2">
                            <i class="fa-solid fa-shield-halved text-danger"></i> 
                            <b class="text-danger">Permanently protected:</b> Schedules with orders CANNOT be deleted to ensure integrity
                        </div>
                        <div>
                            <i class="fa-solid fa-trash-can text-success"></i> 
                            <b class="text-success">Deletable:</b> Schedules with no orders → Permanently delete from DB
                        </div>
                    </div>
                </div>
            </div>

            <!-- TABLE -->
            <div class="table-wrap">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                            <tr>
                                <th style="width:50px;">#</th>
                                <th>Show</th>
                                <th>Showtime</th>
                                <th style="width:160px;">Reason</th>
                                <th style="width:180px;">Order status</th>
                                <th style="width:140px;">Action</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:forEach var="sc" items="${cancelledSchedules}" varStatus="loop">
                                <fmt:formatDate value="${sc.showTime}" pattern="dd/MM/yyyy HH:mm" var="timeFmt"/>
                                
                                <c:set var="hasOrders" value="${hasOrdersMap[sc.scheduleID]}" />
                                <c:set var="orderCount" value="${orderCountMap[sc.scheduleID]}" />

                                <tr>
                                    <td class="fw-bold text-muted">${loop.index + 1}</td>

                                    <td class="fw-bold">
                                        <div class="d-flex align-items-center gap-2">
                                            <i class="fa-solid fa-clapperboard text-primary"></i>
                                            <span>
                                                <c:choose>
                                                    <c:when test="${sc.showID != null}">
                                                        ${sc.showID.showName}
                                                    </c:when>
                                                    <c:otherwise>(No show)</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </div>
                                    </td>

                                    <td>
                                        <i class="fa-regular fa-clock text-secondary"></i>
                                        ${timeFmt}
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${sc.status == 'Deleted'}">
                                                <span class="badge badge-admin-deleted fw-bold">
                                                    <i class="fa-solid fa-user-gear"></i> ADMIN DELETED
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-auto-archived fw-bold">
                                                    <i class="fa-solid fa-robot"></i> AUTO
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${hasOrders}">
                                                <div class="d-flex flex-column gap-1">
                                                    <span class="badge badge-protected fw-bold">
                                                        <i class="fa-solid fa-lock"></i> PROTECTED
                                                    </span>
                                                    <small class="text-muted" style="font-size:11px;">
                                                        <i class="fa-solid fa-ticket"></i> ${orderCount} order(s)
                                                    </small>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge badge-deletable fw-bold">
                                                    <i class="fa-solid fa-check"></i> DELETABLE
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td class="text-nowrap">
                                        <c:choose>
                                            <c:when test="${hasOrders}">
                                                <button class="btn btn-secondary btn-icon" 
                                                        title="🔒 Cannot delete - Has ${orderCount} order(s)"
                                                        disabled>
                                                    <i class="fa-solid fa-lock"></i>
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <button type="button"
                                                        class="btn btn-danger btn-icon"
                                                        title="Permanently delete from database"
                                                        onclick="confirmDelete('${pageContext.request.contextPath}/admin/schedule/cancelled/delete?id=${sc.scheduleID}',
                                                                '<c:out value="${sc.showID != null ? sc.showID.showName : '(No show)'}"/>',
                                                                '<c:out value="${timeFmt}"/>')">
                                                    <i class="fa-solid fa-trash"></i>
                                                </button>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty cancelledSchedules}">
                                <tr>
                                    <td colspan="6" class="text-center py-5 text-secondary">
                                        <i class="fa-regular fa-folder-open" style="font-size:48px;"></i>
                                        <div class="mt-3 fw-bold" style="font-size:16px;">No schedules in the archive yet.</div>
                                        <small class="text-muted">Schedules will be moved here automatically when deleted or finished.</small>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </main>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

    <!-- CONFIRM DELETE MODAL -->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius:20px; overflow:hidden; border:none;">
                <div class="modal-header" style="background:#0f1b33; color:#e8efff; border:none;">
                    <h5 class="modal-title fw-bold">
                        <i class="fa-solid fa-triangle-exclamation text-danger"></i>
                        Confirm permanent deletion
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body text-dark">
                    <div class="d-flex align-items-start gap-3">
                        <div style="width:50px;height:50px;border-radius:18px;display:grid;place-items:center;background:rgba(239,68,68,.12);">
                            <i class="fa-solid fa-trash text-danger fs-3"></i>
                        </div>

                        <div>
                            <div class="fw-bold mb-2" style="font-size:16px;">Are you sure you want to delete permanently?</div>

                            <div class="text-secondary mb-3">
                                <div><span class="fw-bold">Show:</span> <span id="deleteShowName"></span></div>
                                <div class="mt-1"><span class="fw-bold">Showtime:</span> <span id="deleteShowTime"></span></div>
                            </div>

                            <div class="alert alert-danger mb-0">
                                <i class="fa-solid fa-exclamation-triangle"></i>
                                <b>This action cannot be undone!</b>
                                <div class="small mt-1">The schedule will be permanently removed from the database.</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="modal-footer" style="border:none;">
                    <button type="button" class="btn btn-secondary fw-bold" data-bs-dismiss="modal" style="border-radius:14px;">
                        <i class="fa-solid fa-xmark"></i> Cancel
                    </button>

                    <a href="#" id="deleteConfirmBtn" class="btn btn-danger fw-bold" style="border-radius:14px;">
                        <i class="fa-solid fa-trash"></i> Delete permanently
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script>
        function confirmDelete(deleteUrl, showName, showTime) {
            document.getElementById('deleteShowName').textContent = showName || '';
            document.getElementById('deleteShowTime').textContent = showTime || '';
            document.getElementById('deleteConfirmBtn').setAttribute('href', deleteUrl || '#');

            const modal = new bootstrap.Modal(document.getElementById('deleteModal'));
            modal.show();
        }
    </script>

</body>
</html>
