<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Deleted Ticket History</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/tickets-list.css">
</head>

<body>
    <div class="admin-wrap">
        <!-- SIDEBAR -->
        <aside class="sidebar">
            <div class="brand">
                <div class="logo"><i class="fa-solid fa-trash"></i></div>
                <div>
                    <div class="title">Theater Admin</div>
                    <small>Deleted Tickets</small>
                </div>
            </div>

            <hr style="border-color: var(--line);">

            <div class="px-2">
                <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:900;">
                    Navigation
                </div>
                <div class="mt-2 d-grid gap-2">
                    <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/tickets" style="border-radius:14px;">
                        <i class="fa-solid fa-arrow-left"></i> Back to Ticket Management
                    </a>
                </div>

                <hr style="border-color: var(--line); margin: 16px 0;">

                <div class="alert alert-info" style="font-size: 12px; border-radius: 12px;">
                    <i class="fa-solid fa-info-circle"></i> <strong>Ticket archive</strong><br>
                    <small>
                        Deleted tickets are stored permanently for review and auditing.
                        They cannot be restored.
                    </small>
                </div>
            </div>
        </aside>

        <!-- CONTENT -->
        <main class="content">
            <!-- TOPBAR -->
            <div class="topbar">
                <div class="page-h">
                    <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                        <i class="fa-solid fa-trash"></i>
                    </div>
                    <div>
                        <h1>Deleted Ticket History</h1>
                        <div class="crumb">Admin / Tickets / Deleted</div>
                    </div>
                </div>
            </div>

            <!-- STATISTICS -->
            <div class="stats-panel">
                <div class="stat-card">
                    <div class="stat-icon" style="background: rgba(239,68,68,.15);">
                        <i class="fa-solid fa-trash" style="color: #ef4444;"></i>
                    </div>
                    <div>
                        <div class="stat-label">Total deleted tickets</div>
                        <div class="stat-value">${deletedTickets.size()}</div>
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon" style="background: rgba(148,163,184,.15);">
                        <i class="fa-solid fa-clock-rotate-left" style="color: #64748b;"></i>
                    </div>
                    <div>
                        <div class="stat-label">Most recent deletion</div>
                        <div class="stat-value" style="font-size: 16px;">
                            <c:choose>
                                <c:when test="${not empty deletedTickets}">
                                    <fmt:formatDate value="${deletedTickets[0].deletedAt}" pattern="dd/MM HH:mm"/>
                                </c:when>
                                <c:otherwise>—</c:otherwise>
                            </c:choose>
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
                                <th>ID</th>
                                <th>QR Code</th>
                                <th>Show</th>
                                <th>Customer</th>
                                <th>Deleted at</th>
                                <th>Deleted by</th>
                                <th>Reason</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="ticket" items="${deletedTickets}">
                                <tr>
                                    <td class="fw-bold">#${ticket.ticketID}</td>

                                    <td>
                                        <span class="code-pill">
                                            <i class="fa-solid fa-qrcode"></i>
                                            <c:out value="${ticket.QRCode}" />
                                        </span>
                                    </td>

                                    <td class="fw-bold">
                                        <i class="fa-solid fa-clapperboard text-primary"></i>
                                        <c:out value="${ticket.orderDetailID.scheduleID.showID.showName}" />
                                    </td>

                                    <td>
                                        <i class="fa-solid fa-user text-secondary"></i>
                                        <c:out value="${ticket.orderDetailID.orderID.userID.fullName}" />
                                    </td>

                                    <td>
                                        <fmt:formatDate value="${ticket.deletedAt}" pattern="dd/MM/yyyy HH:mm:ss"/>
                                    </td>

                                    <td class="text-secondary">
                                        <c:out value="${ticket.deletedBy}" />
                                    </td>

                                    <td class="text-muted" style="max-width: 200px; overflow: hidden; text-overflow: ellipsis;">
                                        <c:out value="${ticket.deleteReason}" />
                                    </td>

                                    <td class="text-nowrap">
                                        <button class="btn btn-info btn-icon"
                                                title="View details"
                                                data-bs-toggle="modal"
                                                data-bs-target="#deletedModal-${ticket.ticketID}">
                                            <i class="fa-solid fa-eye"></i>
                                        </button>
                                    </td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty deletedTickets}">
                                <tr>
                                    <td colspan="8" class="empty">
                                        <i class="fa-regular fa-folder-open fa-2x"></i>
                                        <div class="mt-2 fw-bold">No deleted tickets yet.</div>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </main>
    </div>

    <!-- DETAIL MODALS -->
    <c:forEach var="ticket" items="${deletedTickets}">
        <div class="modal fade" id="deletedModal-${ticket.ticketID}" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="fa-solid fa-trash me-2 text-danger"></i>
                            Deleted Ticket Details #${ticket.ticketID}
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="alert alert-danger mb-3">
                            <i class="fa-solid fa-triangle-exclamation"></i>
                            <strong>This ticket was deleted</strong> — for reference only, cannot be restored.
                        </div>

                        <table class="table table-bordered mb-0">
                            <tr>
                                <th>QR Code</th>
                                <td>
                                    <span class="code-pill">
                                        <i class="fa-solid fa-qrcode"></i>
                                        <c:out value="${ticket.QRCode}" />
                                    </span>
                                </td>
                            </tr>
                            <tr>
                                <th>Show</th>
                                <td><c:out value="${ticket.orderDetailID.scheduleID.showID.showName}" /></td>
                            </tr>
                            <tr>
                                <th>Showtime</th>
                                <td>
                                    <fmt:formatDate value="${ticket.orderDetailID.scheduleID.showTime}" pattern="dd/MM/yyyy HH:mm"/>
                                </td>
                            </tr>
                            <tr>
                                <th>Seat</th>
                                <td><c:out value="${ticket.orderDetailID.seatID.seatNumber}" /></td>
                            </tr>
                            <tr>
                                <th>Customer</th>
                                <td><c:out value="${ticket.orderDetailID.orderID.userID.fullName}" /></td>
                            </tr>
                            <tr>
                                <th>Issued at</th>
                                <td>
                                    <fmt:formatDate value="${ticket.issuedAt}" pattern="dd/MM/yyyy HH:mm:ss"/>
                                </td>
                            </tr>
                            <tr style="background: rgba(239,68,68,.10);">
                                <th>Deleted at</th>
                                <td>
                                    <fmt:formatDate value="${ticket.deletedAt}" pattern="dd/MM/yyyy HH:mm:ss"/>
                                </td>
                            </tr>
                            <tr style="background: rgba(239,68,68,.10);">
                                <th>Deleted by</th>
                                <td><c:out value="${ticket.deletedBy}" /></td>
                            </tr>
                            <tr style="background: rgba(239,68,68,.10);">
                                <th>Deletion reason</th>
                                <td><c:out value="${ticket.deleteReason}" /></td>
                            </tr>
                        </table>
                    </div>

                    <div class="modal-footer">
                        <button class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal" style="border-radius:14px;">
                            <i class="fa-solid fa-xmark"></i> Close
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
