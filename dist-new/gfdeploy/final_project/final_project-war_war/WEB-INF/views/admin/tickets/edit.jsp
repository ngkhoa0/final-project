<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Edit Ticket #${ticket.ticketID}</title>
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
                        <small>Edit Ticket</small>
                    </div>
                </div>

                <hr style="border-color: var(--line);">

                <div class="px-2">
                    <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:900;">
                        Navigation
                    </div>
                    <div class="mt-2 d-grid gap-2">
                        <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/tickets" style="border-radius:14px;">
                            <i class="fa-solid fa-arrow-left"></i> Back to list
                        </a>
                    </div>

                    <hr style="border-color: var(--line); margin: 16px 0;">

                    <div class="alert alert-warning" style="font-size: 12px; border-radius: 12px;">
                        <i class="fa-solid fa-triangle-exclamation"></i> <strong>UPDATE Rules:</strong><br>
                        <small>
                            • VALID → USED (Check-in) ✅<br>
                            • VALID → CANCELLED ❌ (User only)<br>
                            • CANCELLED → VALID ❌ (Not recoverable)<br>
                            • USED → Cannot be changed ❌<br>
                            • EXPIRED → Cannot be changed ❌
                        </small>
                    </div>
                </div>
            </aside>

            <!-- CONTENT -->
            <main class="content">
                <div class="topbar">
                    <div class="page-h">
                        <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </div>
                        <div>
                            <h1>[UPDATE] Edit Ticket #${ticket.ticketID}</h1>
                            <div class="crumb">Admin / Tickets / Edit</div>
                        </div>
                    </div>
                </div>

                <div class="panel" style="max-width: 800px; margin: 14px auto;">
                    <h5 class="mb-4" style="font-weight:900;">
                        <i class="fa-solid fa-ticket text-warning"></i> Ticket Information
                    </h5>

                    <div class="row g-3 mb-4">
                        <div class="col-md-6">
                            <label class="form-label fw-bold">QR Code</label>
                            <div class="form-control" style="background: rgba(255,255,255,.96); border-radius:10px;">
                                <span class="code-pill">
                                    <i class="fa-solid fa-qrcode"></i>
                                    <c:out value="${ticket.QRCode}" />
                                </span>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold">Current status</label>
                            <div class="form-control" style="background: rgba(255,255,255,.96); border-radius:10px;">
                                <c:set var="stLower" value="${fn:toLowerCase(ticket.status)}" />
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
                            </div>
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-bold">Show</label>
                            <input type="text" class="form-control" readonly
                                   value="${ticket.orderDetailID.scheduleID.showID.showName}"
                                   style="background: rgba(255,255,255,.96); border-radius:10px;">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold">Showtime</label>
                            <input type="text" class="form-control" readonly
                                   value="<fmt:formatDate value='${ticket.orderDetailID.scheduleID.showTime}' pattern='dd/MM/yyyy HH:mm'/>"
                                   style="background: rgba(255,255,255,.96); border-radius:10px;">
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold">Seat</label>
                            <input type="text" class="form-control" readonly
                                   value="${ticket.orderDetailID.seatID.seatNumber}"
                                   style="background: rgba(255,255,255,.96); border-radius:10px;">
                        </div>

                        <div class="col-12">
                            <label class="form-label fw-bold">Customer</label>
                            <input type="text" class="form-control" readonly
                                   value="${ticket.orderDetailID.orderID.userID.fullName}"
                                   style="background: rgba(255,255,255,.96); border-radius:10px;">
                        </div>
                    </div>

                    <hr style="border-color: var(--line); margin: 24px 0;">

                    <h5 class="mb-3" style="font-weight:900;">
                        <i class="fa-solid fa-pen-to-square text-primary"></i> Update status
                    </h5>

                    <c:set var="currentStatus" value="${fn:toLowerCase(ticket.status)}" />

                    <!-- Only allow update if status is VALID -->
                    <c:choose>
                        <c:when test="${currentStatus == 'valid'}">
                            <form method="post" action="${pageContext.request.contextPath}/admin/tickets" onsubmit="return confirmUpdate();">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="id" value="${ticket.ticketID}">

                                <div class="mb-4">
                                    <label class="form-label fw-bold">
                                        <i class="fa-solid fa-toggle-on"></i> New status
                                    </label>
                                    <select name="status" id="statusSelect" class="form-select" required
                                            style="background: rgba(255,255,255,.96); border-radius:10px; font-weight:600;">
                                        <option value="">-- Select status --</option>
                                        <option value="USED">USED - Checked in</option>
                                    </select>
                                </div>

                                <div class="alert alert-info" style="border-radius:12px;">
                                    <i class="fa-solid fa-info-circle"></i> <strong>Note:</strong>
                                    <ul class="mb-0 mt-2" style="font-size: 13px;">
                                        <li>VALID tickets can only be changed to USED (checked in)</li>
                                        <li>❌ Admin is not allowed to cancel tickets (CANCELLED) - Only users can cancel</li>
                                    </ul>
                                </div>

                                <div class="d-flex gap-2 justify-content-end mt-4">
                                    <a href="${pageContext.request.contextPath}/admin/tickets" 
                                       class="btn btn-outline-light fw-bold" style="border-radius:14px;">
                                        <i class="fa-solid fa-xmark"></i> Cancel
                                    </a>

                                    <button type="submit" class="btn btn-primary fw-bold" style="border-radius:14px;">
                                        <i class="fa-solid fa-floppy-disk"></i> Save changes
                                    </button>
                                </div>
                            </form>

                            <!-- QUICK ACTION: Manual Check-In -->
                            <hr style="border-color: var(--line); margin: 24px 0;">

                            <div class="alert alert-success" style="border-radius:12px;">
                                <h6 class="fw-bold mb-2">
                                    <i class="fa-solid fa-user-check"></i> Manual check-in
                                </h6>
                                <p class="mb-3" style="font-size: 13px;">
                                    Admin can manually check in the ticket if the customer has QR code issues.
                                </p>
                                <form method="post" action="${pageContext.request.contextPath}/admin/tickets" 
                                      onsubmit="return confirm('✅ Confirm manual check-in for this ticket?');">
                                    <input type="hidden" name="action" value="checkin">
                                    <input type="hidden" name="id" value="${ticket.ticketID}">
                                    <button type="submit" class="btn btn-success fw-bold" style="border-radius:10px;">
                                        <i class="fa-solid fa-check-circle"></i> Check in now
                                    </button>
                                </form>
                            </div>
                        </c:when>

                        <c:when test="${currentStatus == 'used'}">
                            <div class="alert alert-secondary" style="border-radius:12px;">
                                <h6 class="fw-bold mb-2">
                                    <i class="fa-solid fa-lock"></i> Cannot update
                                </h6>
                                <p class="mb-0" style="font-size: 14px;">
                                    ❌ Used tickets cannot be updated.
                                </p>
                            </div>
                        </c:when>

                        <c:when test="${currentStatus == 'cancelled'}">
                            <div class="alert alert-danger" style="border-radius:12px;">
                                <h6 class="fw-bold mb-2">
                                    <i class="fa-solid fa-ban"></i> Cannot update
                                </h6>
                                <p class="mb-0" style="font-size: 14px;">
                                    ❌ Cancelled tickets cannot be restored or updated.
                                </p>
                            </div>
                        </c:when>

                        <c:when test="${currentStatus == 'expired'}">
                            <div class="alert alert-warning" style="border-radius:12px;">
                                <h6 class="fw-bold mb-2">
                                    <i class="fa-solid fa-clock"></i> Cannot update
                                </h6>
                                <p class="mb-0" style="font-size: 14px;">
                                    ❌ Expired tickets cannot be updated.
                                </p>
                            </div>
                        </c:when>
                    </c:choose>
                </div>
            </main>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script>
                                          function confirmUpdate() {
                                              const select = document.getElementById('statusSelect');
                                              const newStatus = select.value;

                                              if (!newStatus) {
                                                  alert('⚠️ Please select a new status!');
                                                  return false;
                                              }

                                              return confirm(
                                                      '⚠️ CONFIRM UPDATE\n\n' +
                                                      'Ticket: #${ticket.ticketID}\n' +
                                                      'From: VALID\n' +
                                                      'To: ' + newStatus + '\n\n' +
                                                      'Are you sure you want to check in this ticket?'
                                                      );
                                          }
        </script>
    </body>
</html>
