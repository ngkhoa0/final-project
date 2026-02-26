<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Tickets for Show: ${show.showName}</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/tickets-list.css">
    </head>

    <body>
        <div class="admin-wrap">

            <!-- SIDEBAR -->
            <aside class="sidebar">
                <div class="brand">
                    <div class="logo"><i class="fa-solid fa-masks-theater"></i></div>
                    <div>
                        <div class="title">Theater Admin</div>
                        <small>View by Show</small>
                    </div>
                </div>

                <hr style="border-color: var(--line);">

                <div class="px-2">
                    <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:900; letter-spacing:.3px;">
                        Navigation
                    </div>
                    <div class="mt-2 d-grid gap-2">
                        <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/tickets" style="border-radius:14px;">
                            <i class="fa-solid fa-arrow-left"></i> Back to ticket list
                        </a>
                        <a class="btn btn-outline-warning fw-bold" href="${pageContext.request.contextPath}/admin/dashboard" style="border-radius:14px;">
                            <i class="fa-solid fa-gauge"></i> Dashboard
                        </a>
                    </div>

                    <hr style="border-color: var(--line); margin: 16px 0;">

                    <!-- Show Info Card -->
                    <div class="show-info-card">
                        <div class="show-poster">
                            <c:choose>
                                <c:when test="${not empty show.showImage}">
                                    <img src="${pageContext.request.contextPath}/${show.showImage}" alt="${show.showName}">
                                </c:when>
                                <c:otherwise>
                                    <div class="no-poster">
                                        <i class="fa-solid fa-image"></i>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="show-info">
                            <div class="show-title">${show.showName}</div>
                            <div class="show-meta">
                                <div><i class="fa-solid fa-clock"></i> ${show.durationMinutes} minutes</div>
                                <c:if test="${not empty show.description}">
                                    <div><i class="fa-solid fa-info-circle"></i> ${fn:substring(show.description, 0, 50)}...</div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </aside>

            <!-- CONTENT -->
            <main class="content">

                <!-- TOPBAR -->
                <div class="topbar">
                    <div class="page-h">
                        <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                            <i class="fa-solid fa-clapperboard"></i>
                        </div>
                        <div>
                            <h1>Tickets for Show: <span style="color: #fbbf24;">${show.showName}</span></h1>
                            <div class="crumb">Admin / Ticket Management / By Show / ${show.showName}</div>
                        </div>
                    </div>
                </div>

                <!-- STATISTICS FOR THIS SHOW -->
                <div class="stats-panel">
                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(34,197,94,.15);">
                            <i class="fa-solid fa-ticket" style="color: #22c55e;"></i>
                        </div>
                        <div>
                            <div class="stat-label">Total tickets sold</div>
                            <div class="stat-value">${totalTickets}</div>
                        </div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(79,70,229,.15);">
                            <i class="fa-solid fa-circle-check" style="color: #4f46e5;"></i>
                        </div>
                        <div>
                            <div class="stat-label">Valid tickets</div>
                            <div class="stat-value">${validCount}</div>
                        </div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(148,163,184,.15);">
                            <i class="fa-solid fa-circle-dot" style="color: #64748b;"></i>
                        </div>
                        <div>
                            <div class="stat-label">Checked-in</div>
                            <div class="stat-value">${usedCount}</div>
                        </div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(239,68,68,.15);">
                            <i class="fa-solid fa-ban" style="color: #ef4444;"></i>
                        </div>
                        <div>
                            <div class="stat-label">Cancelled</div>
                            <div class="stat-value">${cancelledCount}</div>
                        </div>
                    </div>
                </div>

                <!-- TICKETS TABLE -->
                <div class="table-wrap">
                    <div class="d-flex align-items-center justify-content-between mb-3 px-3 pt-3">
                        <h6 class="mb-0 fw-bold" style="color: #64748b;">
                            <i class="fa-solid fa-list" style="color: #fbbf24;"></i>
                            Ticket list (${fn:length(tickets)} tickets currently)
                        </h6>
                        <button class="btn btn-sm btn-outline-dark" onclick="window.print()" style="border-radius:10px;">
                            <i class="fa-solid fa-print"></i> Print list
                        </button>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead>
                                <tr>
                                    <th style="width:80px;">ID</th>
                                    <th>QR Code</th>
                                    <th>Showtime</th>
                                    <th>Customer</th>
                                    <th>Seat</th>
                                    <th>Status</th>
                                    <th>Check-in</th>
                                    <th style="width:150px;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="ticket" items="${tickets}">
                                    <c:set var="stLower" value="${ticket.status != null ? fn:toLowerCase(ticket.status) : ''}" />
                                    <tr>
                                        <td class="fw-bold">#${ticket.ticketID}</td>

                                        <td>
                                            <span class="code-pill">
                                                <i class="fa-solid fa-qrcode"></i>
                                                <c:out value="${ticket.QRCode}" />
                                            </span>
                                        </td>

                                        <td class="fw-bold">
                                            <i class="fa-solid fa-calendar-days text-warning"></i>
                                            <fmt:formatDate value="${ticket.orderDetailID.scheduleID.showTime}" pattern="dd/MM/yyyy HH:mm"/>
                                        </td>

                                        <td>
                                            <i class="fa-solid fa-user text-secondary"></i>
                                            <c:out value="${ticket.orderDetailID.orderID.userID.fullName}" />
                                        </td>

                                        <td class="fw-bold">
                                            <span class="seat-badge">
                                                <i class="fa-solid fa-chair"></i>
                                                <c:out value="${ticket.orderDetailID.seatID.seatNumber}" />
                                            </span>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${stLower == 'valid'}">
                                                    <span class="status-badge st-valid">
                                                        <i class="fa-solid fa-circle-check"></i> VALID
                                                    </span>
                                                </c:when>
                                                <c:when test="${stLower == 'used'}">
                                                    <span class="status-badge st-used">
                                                        <i class="fa-solid fa-circle-dot"></i> USED
                                                    </span>
                                                </c:when>
                                                <c:when test="${stLower == 'cancelled'}">
                                                    <span class="status-badge st-cancelled">
                                                        <i class="fa-solid fa-ban"></i> CANCELLED
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge">
                                                        <c:out value="${ticket.status}" />
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td>
                                            <c:choose>
                                                <c:when test="${not empty ticket.checkInAt}">
                                                    <span class="text-success fw-bold">
                                                        <i class="fa-solid fa-check"></i>
                                                        <fmt:formatDate value="${ticket.checkInAt}" pattern="HH:mm dd/MM"/>
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">
                                                        <i class="fa-solid fa-minus"></i> Not yet
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <td class="text-nowrap">
                                            <button class="btn btn-info btn-icon"
                                                    title="View details"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#ticketModal-${ticket.ticketID}">
                                                <i class="fa-solid fa-eye"></i>
                                            </button>

                                            <c:if test="${stLower == 'valid'}">
                                                <a href="${pageContext.request.contextPath}/admin/tickets?action=edit&id=${ticket.ticketID}"
                                                   class="btn btn-warning btn-icon"
                                                   title="Check-in">
                                                    <i class="fa-solid fa-pen-to-square"></i>
                                                </a>
                                            </c:if>

                                            <c:if test="${stLower == 'cancelled'}">
                                                <button class="btn btn-danger btn-icon"
                                                        title="Delete ticket"
                                                        onclick="confirmDelete(${ticket.ticketID}, '${ticket.QRCode}')">
                                                    <i class="fa-solid fa-trash-alt"></i>
                                                </button>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty tickets}">
                                    <tr>
                                        <td colspan="8" class="empty">
                                            <i class="fa-regular fa-folder-open fa-2x"></i>
                                            <div class="mt-2 fw-bold">
                                                No tickets have been sold for this show yet.
                                            </div>
                                        </td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- PAGINATION -->
                <c:if test="${totalPages > 1}">
                    <nav class="mt-4 d-flex justify-content-center">
                        <ul class="pagination">
                            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/admin/tickets?action=byShow&id=${show.showID}&page=${currentPage - 1}">
                                    <i class="fa-solid fa-arrow-left"></i> Previous
                                </a>
                            </li>

                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <li class="page-item ${i == currentPage ? 'active' : ''}">
                                    <a class="page-link" href="${pageContext.request.contextPath}/admin/tickets?action=byShow&id=${show.showID}&page=${i}">
                                        ${i}
                                    </a>
                                </li>
                            </c:forEach>

                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/admin/tickets?action=byShow&id=${show.showID}&page=${currentPage + 1}">
                                    Next <i class="fa-solid fa-arrow-right"></i>
                                </a>
                            </li>
                        </ul>
                    </nav>
                </c:if>

            </main>
        </div>

        <!-- DETAIL MODALS -->
        <c:forEach var="ticket" items="${tickets}">
            <c:set var="stLower" value="${ticket.status != null ? fn:toLowerCase(ticket.status) : ''}" />
            <div class="modal fade" id="ticketModal-${ticket.ticketID}" tabindex="-1" aria-hidden="true">
                <div class="modal-dialog modal-lg modal-dialog-centered">
                    <div class="modal-content">
                        <div class="modal-header">
                            <h5 class="modal-title">
                                <i class="fa-solid fa-ticket me-2 text-warning"></i>
                                Ticket details #${ticket.ticketID}
                            </h5>
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                        </div>

                        <div class="modal-body">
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
                                    <td><c:out value="${show.showName}" /></td>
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
                                    <th>Email</th>
                                    <td><c:out value="${ticket.orderDetailID.orderID.userID.email}" /></td>
                                </tr>
                                <tr>
                                    <th>Status</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${stLower == 'valid'}">
                                                <span class="status-badge st-valid">
                                                    <i class="fa-solid fa-circle-check"></i> VALID
                                                </span>
                                            </c:when>
                                            <c:when test="${stLower == 'used'}">
                                                <span class="status-badge st-used">
                                                    <i class="fa-solid fa-circle-dot"></i> USED
                                                </span>
                                            </c:when>
                                            <c:when test="${stLower == 'cancelled'}">
                                                <span class="status-badge st-cancelled">
                                                    <i class="fa-solid fa-ban"></i> CANCELLED
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-badge">
                                                    <c:out value="${ticket.status}" />
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Issued at</th>
                                    <td>
                                        <fmt:formatDate value="${ticket.issuedAt}" pattern="dd/MM/yyyy HH:mm:ss"/>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Check-in</th>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty ticket.checkInAt}">
                                                <fmt:formatDate value="${ticket.checkInAt}" pattern="dd/MM/yyyy HH:mm:ss"/>
                                            </c:when>
                                            <c:otherwise>Not checked in yet</c:otherwise>
                                        </c:choose>
                                    </td>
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

        <!-- Delete Modal -->
        <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">
                            <i class="fa-solid fa-triangle-exclamation me-2"></i>
                            CONFIRM TICKET DELETION
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <p class="mb-2"><strong>Ticket:</strong> <span id="deleteTicketId"></span></p>
                        <p class="mb-3"><strong>QR Code:</strong> <span id="deleteQrCode"></span></p>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn btn-danger" id="confirmDeleteBtn">
                            <i class="fa-solid fa-trash-alt"></i> Delete ticket
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            let deleteTicketIdGlobal = null;
            const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));

            function confirmDelete(ticketId, qrCode) {
                deleteTicketIdGlobal = ticketId;
                document.getElementById('deleteTicketId').textContent = '#' + ticketId;
                document.getElementById('deleteQrCode').textContent = qrCode;
                deleteModal.show();
            }

            document.getElementById('confirmDeleteBtn').addEventListener('click', function () {
                if (deleteTicketIdGlobal) {
                    window.location.href = '${pageContext.request.contextPath}/admin/tickets?action=delete&id=' + deleteTicketIdGlobal;
                }
            });
        </script>

        <style>
            .show-info-card {
                padding: 14px;
                border-radius: 14px;
                background: rgba(255,255,255,.06);
                border: 1px solid var(--line);
            }

            .show-poster {
                width: 100%;
                aspect-ratio: 2/3;
                border-radius: 10px;
                overflow: hidden;
                margin-bottom: 12px;
            }

            .show-poster img {
                width: 100%;
                height: 100%;
                object-fit: cover;
            }

            .no-poster {
                width: 100%;
                height: 100%;
                display: grid;
                place-items: center;
                background: rgba(255,255,255,.1);
                color: var(--muted);
                font-size: 32px;
            }

            .show-title {
                font-weight: 900;
                font-size: 15px;
                margin-bottom: 8px;
                line-height: 1.3;
            }

            .show-meta {
                font-size: 12px;
                color: var(--muted);
                display: flex;
                flex-direction: column;
                gap: 4px;
            }

            .show-meta i {
                width: 16px;
            }

            .seat-badge {
                display: inline-flex;
                align-items: center;
                gap: 6px;
                padding: 5px 10px;
                border-radius: 8px;
                background: rgba(79,70,229,.1);
                border: 1px solid rgba(79,70,229,.2);
                color: #4f46e5;
                font-weight: 900;
                font-size: 12px;
            }
        </style>
    </body>
</html>
