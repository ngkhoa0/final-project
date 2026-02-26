<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Ticket Management - Smart Search</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/tickets-list.css">
        <style>
            /* Quick Search Bar */
            .quick-search-bar {
                margin-top: 14px;
                padding: 0;
            }

            .quick-search-input-group {
                position: relative;
                display: flex;
                align-items: center;
            }

            .search-icon {
                position: absolute;
                left: 18px;
                color: #94a3b8;
                font-size: 18px;
                pointer-events: none;
            }

            .quick-search-input {
                width: 100%;
                padding: 16px 50px 16px 50px;
                border-radius: 16px;
                border: 2px solid rgba(255,255,255,.15);
                background: rgba(255,255,255,.08);
                color: #e8efff;
                font-size: 15px;
                font-weight: 600;
                backdrop-filter: blur(10px);
                transition: all .3s ease;
            }

            .quick-search-input::placeholder {
                color: #94a3b8;
            }

            .quick-search-input:focus {
                outline: none;
                border-color: #4f46e5;
                background: rgba(255,255,255,.12);
                box-shadow: 0 0 0 4px rgba(79,70,229,.15);
            }

            .clear-btn {
                position: absolute;
                right: 12px;
                width: 32px;
                height: 32px;
                border-radius: 10px;
                border: none;
                background: rgba(239,68,68,.2);
                color: #ef4444;
                display: grid;
                place-items: center;
                cursor: pointer;
                transition: all .2s ease;
            }

            .clear-btn:hover {
                background: rgba(239,68,68,.3);
                transform: scale(1.05);
            }

            /* Show Link */
            .show-link {
                color: #4f46e5;
                font-weight: 700;
                text-decoration: none;
                transition: all .2s ease;
                display: inline-flex;
                align-items: center;
                gap: 6px;
            }

            .show-link:hover {
                color: #06b6d4;
                transform: translateX(3px);
            }

            /* Seat Badge */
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
    </head>

    <body>
        <div class="admin-wrap">

            <!-- SIDEBAR -->
            <aside class="sidebar">
                <div class="brand">
                    <div class="logo"><i class="fa-solid fa-masks-theater"></i></div>
                    <div>
                        <div class="title">Theater Admin</div>
                        <small>Smart Ticket Search</small>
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
                        <a class="btn btn-outline-danger fw-bold" href="${pageContext.request.contextPath}/admin/tickets?action=deleted" style="border-radius:14px;">
                            <i class="fa-solid fa-trash"></i> Deleted tickets
                        </a>
                        <button class="btn btn-light fw-bold" onclick="window.print()" style="border-radius:14px;">
                            <i class="fa-solid fa-print"></i> Print report
                        </button>
                    </div>

                    <hr style="border-color: var(--line); margin: 16px 0;">

                    <div class="alert alert-info" style="font-size: 12px; border-radius: 12px; color: #fbbf24;">
                        <i class="fa-solid fa-lightbulb"></i> <strong>Tips:</strong><br>
                        <small>
                            • You can quickly search by pasting an order ID<br>
                            • You can search seats quickly<br>
                            • Combine filters to find the exact ticket you need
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
                            <i class="fa-solid fa-ticket"></i>
                        </div>
                        <div>
                            <h1>Ticket Management (Smart Search)</h1>
                            <div class="crumb">Admin / Ticket Management / List</div>
                        </div>
                    </div>
                </div>

                <!-- SUCCESS/ERROR MESSAGES -->
                <c:if test="${not empty sessionScope.success}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert" style="border-radius:14px; margin-top:14px;">
                        <i class="fa-solid fa-circle-check"></i> ${sessionScope.success}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="success" scope="session"/>
                </c:if>

                <c:if test="${not empty sessionScope.error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert" style="border-radius:14px; margin-top:14px;">
                        <i class="fa-solid fa-triangle-exclamation"></i> ${sessionScope.error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="error" scope="session"/>
                </c:if>

                <!-- QUICK SEARCH BAR -->
                <div class="quick-search-bar">
                    <form method="get" action="${pageContext.request.contextPath}/admin/tickets" id="quickSearchForm">
                        <div class="quick-search-input-group">
                            <i class="fa-solid fa-magnifying-glass search-icon"></i>
                            <input type="text"
                                   name="q"
                                   class="quick-search-input"
                                   placeholder="🔍 Quick search: QR code, customer name, seat number..."
                                   value="${param.q}"
                                   autocomplete="off">
                            <c:if test="${not empty param.q}">
                                <button type="button" class="clear-btn" onclick="clearQuickSearch()">
                                    <i class="fa-solid fa-xmark"></i>
                                </button>
                            </c:if>
                        </div>
                    </form>
                </div>

                <!-- ADVANCED FILTERS -->
                <div class="panel">
                    <div class="d-flex align-items-center justify-content-between mb-3">
                        <h6 class="mb-0" style="font-weight:900; letter-spacing:.2px;">
                            <i class="fa-solid fa-sliders"></i> Advanced filters
                        </h6>
                        <div class="d-flex gap-2">
                            <c:if test="${hasSearchParams}">
                                <a href="${pageContext.request.contextPath}/admin/tickets" class="btn btn-sm btn-outline-light" style="border-radius:10px;">
                                    <i class="fa-solid fa-xmark"></i> Clear filters
                                </a>
                            </c:if>
                            <button type="button" class="btn btn-sm btn-outline-warning" onclick="toggleAdvancedFilters()" style="border-radius:10px;">
                                <i class="fa-solid fa-chevron-down" id="toggleIcon"></i>
                                <span id="toggleText">Show</span>
                            </button>
                        </div>
                    </div>

                    <div id="advancedFilters" style="display: none;">
                        <form method="get" action="${pageContext.request.contextPath}/admin/tickets">
                            <div class="row g-3">
                                <!-- Filter by Show - MOST IMPORTANT -->
                                <div class="col-md-4">
                                    <label class="form-label fw-bold">
                                        <i class="fa-solid fa-clapperboard"></i> Select show
                                    </label>
                                    <select name="showId" class="form-select" style="border-radius:10px;">
                                        <option value="ALL"
                                                ${empty param.showId or param.showId eq 'ALL' ? 'selected' : ''}>
                                            -- All shows (${fn:length(allShows)} shows) --
                                        </option>

                                        <c:forEach var="show" items="${allShows}">
                                            <option value="${show.showID}"
                                                    ${param.showId eq show.showID.toString() ? 'selected' : ''}>
                                                ${show.showName}
                                            </option>
                                        </c:forEach>

                                    </select>
                                </div>

                                <!-- Status -->
                                <div class="col-md-3">
                                    <label class="form-label fw-bold">
                                        <i class="fa-solid fa-toggle-on"></i> Status
                                    </label>
                                    <select name="status" class="form-select" style="border-radius:10px;">
                                        <option value="ALL" ${param.status == 'ALL' || empty param.status ? 'selected' : ''}>All</option>
                                        <option value="VALID" ${param.status == 'VALID' ? 'selected' : ''}>VALID</option>
                                        <option value="USED" ${param.status == 'USED' ? 'selected' : ''}>USED</option>
                                        <option value="CANCELLED" ${param.status == 'CANCELLED' ? 'selected' : ''}>CANCELLED</option>
                                    </select>
                                </div>

                                <!-- QR Code -->
                                <div class="col-md-3">
                                    <label class="form-label fw-bold">
                                        <i class="fa-solid fa-qrcode"></i> QR code
                                    </label>
                                    <input type="text"
                                           name="qrCode"
                                           class="form-control"
                                           placeholder="e.g. TKT-ABC123"
                                           value="${param.qrCode}"
                                           style="border-radius:10px;">
                                </div>

                                <!-- Customer Name -->
                                <div class="col-md-2">
                                    <label class="form-label fw-bold">
                                        <i class="fa-solid fa-user"></i> Customer
                                    </label>
                                    <input type="text"
                                           name="customerName"
                                           class="form-control"
                                           placeholder="Nguyen..."
                                           value="${param.customerName}"
                                           style="border-radius:10px;">
                                </div>

                                <!-- From Date -->
                                <div class="col-md-3">
                                    <label class="form-label fw-bold">
                                        <i class="fa-solid fa-calendar"></i> From date
                                    </label>
                                    <input type="date"
                                           name="fromDate"
                                           class="form-control"
                                           value="${param.fromDate}"
                                           style="border-radius:10px;">
                                </div>

                                <!-- To Date -->
                                <div class="col-md-3">
                                    <label class="form-label fw-bold">
                                        <i class="fa-solid fa-calendar"></i> To date
                                    </label>
                                    <input type="date"
                                           name="toDate"
                                           class="form-control"
                                           value="${param.toDate}"
                                           style="border-radius:10px;">
                                </div>

                                <!-- Submit Button -->
                                <div class="col-md-6 d-flex align-items-end">
                                    <button type="submit" class="btn btn-warning fw-bold w-100" style="border-radius:10px;">
                                        <i class="fa-solid fa-filter"></i> Apply filters
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- STATISTICS PANEL -->
                <div class="stats-panel">
                    <div class="stat-card">
                        <div class="stat-icon" style="background: rgba(34,197,94,.15);">
                            <i class="fa-solid fa-ticket" style="color: #22c55e;"></i>
                        </div>
                        <div>
                            <div class="stat-label">Total tickets</div>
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
                            <div class="stat-label">Used</div>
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

                <!-- TABLE -->
                <div class="table-wrap">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead>
                                <tr>
                                    <th style="width:90px;">ID</th>
                                    <th>QR Code</th>
                                    <th>Show</th>
                                    <th>Customer</th>
                                    <th>Seat</th>
                                    <th>Status</th>
                                    <th style="width:180px;">Actions</th>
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

                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/tickets?action=byShow&id=${ticket.orderDetailID.scheduleID.showID.showID}"
                                               class="show-link">
                                                <i class="fa-solid fa-clapperboard"></i>
                                                <c:out value="${ticket.orderDetailID.scheduleID.showID.showName}" />
                                            </a>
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

                                        <td class="text-nowrap">
                                            <button class="btn btn-info btn-icon"
                                                    title="View details"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#ticketModal-${ticket.ticketID}">
                                                <i class="fa-solid fa-eye"></i>
                                            </button>

                                            <a href="${pageContext.request.contextPath}/admin/tickets?action=edit&id=${ticket.ticketID}"
                                               class="btn btn-warning btn-icon"
                                               title="Edit / Check-in">
                                                <i class="fa-solid fa-pen-to-square"></i>
                                            </a>

                                            <c:choose>
                                                <c:when test="${stLower == 'cancelled'}">
                                                    <button class="btn btn-danger btn-icon"
                                                            title="Delete ticket"
                                                            onclick="confirmDelete(${ticket.ticketID}, '${ticket.QRCode}')">
                                                        <i class="fa-solid fa-trash-alt"></i>
                                                    </button>
                                                </c:when>
                                                <c:otherwise>
                                                    <button class="btn btn-secondary btn-icon"
                                                            disabled
                                                            title="Only CANCELLED tickets can be deleted">
                                                        <i class="fa-solid fa-ban"></i>
                                                    </button>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty tickets}">
                                    <tr>
                                        <td colspan="7" class="empty">
                                            <i class="fa-regular fa-folder-open fa-2x"></i>
                                            <div class="mt-2 fw-bold">
                                                <c:choose>
                                                    <c:when test="${hasSearchParams}">
                                                        No matching tickets found.
                                                    </c:when>
                                                    <c:otherwise>
                                                        No tickets yet.
                                                    </c:otherwise>
                                                </c:choose>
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
                                <a class="page-link" href="${pageContext.request.contextPath}/admin/tickets?page=${currentPage - 1}&q=${param.q}&qrCode=${param.qrCode}&status=${param.status}&customerName=${param.customerName}&showId=${param.showId}&fromDate=${param.fromDate}&toDate=${param.toDate}">
                                    <i class="fa-solid fa-arrow-left"></i> Previous
                                </a>
                            </li>

                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <c:if test="${i == 1 || i == totalPages || (i >= currentPage - 2 && i <= currentPage + 2)}">
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link" href="${pageContext.request.contextPath}/admin/tickets?page=${i}&q=${param.q}&qrCode=${param.qrCode}&status=${param.status}&customerName=${param.customerName}&showId=${param.showId}&fromDate=${param.fromDate}&toDate=${param.toDate}">
                                            ${i}
                                        </a>
                                    </li>
                                </c:if>
                                <c:if test="${(i == 2 && currentPage > 4) || (i == totalPages - 1 && currentPage < totalPages - 3)}">
                                    <li class="page-item disabled">
                                        <span class="page-link">...</span>
                                    </li>
                                </c:if>
                            </c:forEach>

                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/admin/tickets?page=${currentPage + 1}&q=${param.q}&qrCode=${param.qrCode}&status=${param.status}&customerName=${param.customerName}&showId=${param.showId}&fromDate=${param.fromDate}&toDate=${param.toDate}">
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
                                Ticket Details #${ticket.ticketID}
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
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fa-solid fa-xmark"></i> Cancel
                        </button>
                        <button type="button" class="btn btn-danger" id="confirmDeleteBtn">
                            <i class="fa-solid fa-trash-alt"></i> Delete ticket
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script src="${pageContext.request.contextPath}/js/admin/tickets-list.js"></script>
    </body>
</html>
