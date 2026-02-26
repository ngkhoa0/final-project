<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/orders-list.css">
</head>
<body>
<div class="admin-wrap">
    <aside class="sidebar">
        <div class="brand">
            <div class="logo"><i class="fa-solid fa-masks-theater"></i></div>
            <div>
                <div class="title">Theater Admin</div>
                <small>Order Management</small>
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
            </div>
        </div>
    </aside>

    <main class="content">
        <div class="topbar">
            <div class="page-h">
                <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                    <i class="fa-solid fa-receipt"></i>
                </div>
                <div>
                    <h1>Order List</h1>
                    <div class="crumb">Admin / Order Management</div>
                </div>
            </div>
        </div>

        <!-- ==================== STATS ==================== -->
        <div class="stat-grid">
            <div class="stat">
                <div>
                    <div class="label">Total Orders</div>
                    <div class="value">
                        <c:out value="${totalOrders}" default="0"/>
                    </div>
                </div>
                <div class="icon i-total"><i class="fa-solid fa-layer-group"></i></div>
            </div>

            <div class="stat">
                <div>
                    <div class="label">Confirmed</div>
                    <div class="value">
                        <c:out value="${confirmedCount}" default="0"/>
                    </div>
                </div>
                <div class="icon i-confirm"><i class="fa-solid fa-circle-check"></i></div>
            </div>

            <div class="stat">
                <div>
                    <div class="label">Paid</div>
                    <div class="value">
                        <c:out value="${paidCount}" default="0"/>
                    </div>
                </div>
                <div class="icon i-paid"><i class="fa-solid fa-money-check-dollar"></i></div>
            </div>
        </div>

        <!-- ==================== FILTER PANEL ==================== -->
        <div class="panel">
            <div class="row g-2 align-items-center">
                <div class="col-lg-6">
                    <label class="form-label fw-bold mb-1" style="color:#e6ecff;">Filter by status</label>
                    <select id="filterStatus" class="form-select">
                        <option value="">All statuses</option>
                        <option value="CONFIRMED">Confirmed</option>
                        <option value="PENDING">Pending</option>
                        <option value="CANCELLED">Cancelled</option>
                    </select>
                </div>
                <div class="col-lg-6">
                    <label class="form-label fw-bold mb-1" style="color:#e6ecff;">Filter by payment</label>
                    <select id="filterPayment" class="form-select">
                        <option value="">All payments</option>
                        <option value="PAID">Paid</option>
                        <option value="PENDING">Unpaid</option>
                    </select>
                </div>
            </div>
        </div>

        <!-- ==================== TABLE ==================== -->
        <c:choose>
            <c:when test="${empty orders}">
                <div class="table-wrap">
                    <div class="empty">
                        <i class="fa-regular fa-folder-open fa-2x"></i>
                        <div class="mt-2 fw-bold">No orders yet.</div>
                        <div class="mt-1">Orders will appear here when customers place tickets.</div>
                    </div>
                </div>
            </c:when>

            <c:otherwise>
                <div class="table-wrap">
                    <div class="table-responsive">
                        <table id="ordersTable" class="table table-hover align-middle mb-0">
                            <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Order Date</th>
                                <th>Total</th>
                                <th>Payment</th>
                                <th>Status</th>
                                <th>Method</th>
                                <th>Actions</th>
                            </tr>
                            </thead>

                            <tbody>
                            <c:forEach var="order" items="${orders}">
                                <tr data-status="${order.status}" data-payment="${order.paymentStatus}">
                                    <td class="fw-bold">#${order.orderID}</td>

                                    <td>
                                        <div class="fw-bold">${order.userID.fullName}</div>
                                        <div class="text-secondary small">${order.userID.email}</div>
                                    </td>

                                    <td>
                                        <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
                                    </td>

                                    <td class="fw-bold">
                                        <fmt:formatNumber value="${order.finalAmount}" type="number" maxFractionDigits="0"/> đ
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${order.paymentStatus == 'PAID'}">
                                                <span class="status-badge pay-paid">
                                                    <i class="fa-solid fa-circle-check"></i> Paid
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-badge pay-unpaid">
                                                    <i class="fa-solid fa-clock"></i> Unpaid
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <td>
                                        <c:choose>
                                            <c:when test="${order.status == 'CONFIRMED'}">
                                                <span class="status-badge st-confirmed">
                                                    <i class="fa-solid fa-badge-check"></i> CONFIRMED
                                                </span>
                                            </c:when>
                                            <c:when test="${order.status == 'CANCELLED'}">
                                                <span class="status-badge st-cancelled">
                                                    <i class="fa-solid fa-ban"></i> CANCELLED
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-badge st-pending">
                                                    <i class="fa-solid fa-hourglass-half"></i> PENDING
                                                </span>
                                            </c:otherwise>
                                        </c:choose>

                                        <%-- ✅ CANCELLATION REQUEST BADGE --%>
                                        <c:if test="${order.cancellationRequested}">
                                            <span class="req-cancel">
                                                <i class="fa-solid fa-triangle-exclamation"></i> Cancellation requested
                                            </span>
                                        </c:if>

                                        <%-- ✅ SEAT CHANGE REQUEST BADGE --%>
                                        <c:if test="${order.seatChangeRequested && order.seatChangeStatus == 'PENDING'}">
                                            <span class="req-seat-change">
                                                <i class="fa-solid fa-sync"></i> Seat change requested
                                            </span>
                                        </c:if>
                                    </td>

                                    <td>${order.paymentMethod}</td>

                                    <td class="text-nowrap">
                                        <a href="${pageContext.request.contextPath}/admin/orders?action=view&id=${order.orderID}"
                                           class="btn btn-info btn-icon text-white">
                                            <i class="fa-solid fa-eye"></i> View
                                        </a>

                                        <c:if test="${order.status != 'CANCELLED' && order.cancellationRequested}">
                                            <button type="button"
                                                    class="btn btn-danger btn-icon"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#confirmApproveCancelModal"
                                                    data-order-id="${order.orderID}">
                                                <i class="fa-solid fa-check"></i> Approve cancellation
                                            </button>

                                            <form id="approveCancelForm-${order.orderID}"
                                                  action="${pageContext.request.contextPath}/admin/orders"
                                                  method="post" style="display:none;">
                                                <input type="hidden" name="action" value="approveCancel">
                                                <input type="hidden" name="orderId" value="${order.orderID}">
                                            </form>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- ==================== PAGINATION ==================== -->
                <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mt-3">
                    <div class="small text-secondary">
                        Showing page <b>${currentPage}</b> of <b>${totalPages}</b> (20 orders per page)
                    </div>

                    <nav aria-label="Orders pagination">
                        <ul class="pagination pagination-sm mb-0">

                            <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                <a class="page-link"
                                   href="${pageContext.request.contextPath}/admin/orders?page=${currentPage - 1}">
                                    <i class="fa-solid fa-chevron-left"></i>
                                </a>
                            </li>

                            <c:forEach var="p" begin="1" end="${totalPages}">
                                <li class="page-item ${p == currentPage ? 'active' : ''}">
                                    <a class="page-link"
                                       href="${pageContext.request.contextPath}/admin/orders?page=${p}">
                                        ${p}
                                    </a>
                                </li>
                            </c:forEach>

                            <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                <a class="page-link"
                                   href="${pageContext.request.contextPath}/admin/orders?page=${currentPage + 1}">
                                    <i class="fa-solid fa-chevron-right"></i>
                                </a>
                            </li>

                        </ul>
                    </nav>
                </div>

            </c:otherwise>
        </c:choose>

    </main>
</div>

<!-- ==================== MODAL: APPROVE CANCEL ==================== -->
<div class="modal fade" id="confirmApproveCancelModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title fw-bold">
                    <i class="fa-solid fa-triangle-exclamation text-danger me-2"></i>
                    Approve order cancellation request
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <div class="alert alert-danger mb-0">
                    Are you sure you want to <b>APPROVE CANCELLATION</b> for order
                    <b id="cancelOrderIdText">#</b>?
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fa-solid fa-xmark me-1"></i> Cancel
                </button>
                <button type="button" id="btnConfirmApproveCancel" class="btn btn-danger">
                    <i class="fa-solid fa-ban me-1"></i> Confirm approval
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/js/admin/orders-list.js"></script>
</body>
</html>
