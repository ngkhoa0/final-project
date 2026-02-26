<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Process Refunds for Cancelled Shows</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/orders-list.css">

        <style>
            /* =========================================================
             BUTTON EFFECTS
             ========================================================= */
            .btn-success:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(34,197,94,0.5) !important;
            }

            /* =========================================================
               ANIMATIONS
               ========================================================= */
            @keyframes pulse-glow {
                0%, 100% {
                    box-shadow: 0 10px 30px rgba(34,197,94,0.4);
                }
                50% {
                    box-shadow: 0 10px 40px rgba(34,197,94,0.6);
                }
            }

            .refund-form.show {
                animation: slideDown 0.3s ease-out;
            }

            @keyframes slideDown {
                from {
                    opacity: 0;
                    transform: translateY(-10px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            /* =========================================================
               ALERT / INFO BLOCKS
               ========================================================= */
            .alert-banner {
                background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
                color: white;
                padding: 25px;
                border-radius: 16px;
                border: 2px solid rgba(255,255,255,0.2);
                box-shadow: 0 15px 40px rgba(231,76,60,0.5);
                margin-bottom: 30px;
            }

            .alert-banner h3 {
                margin: 0 0 15px 0;
                font-size: 1.5rem;
                font-weight: 900;
            }

            .total-box {
                background: rgba(34,197,94,0.1);
                border: 2px solid #22c55e;
                border-radius: 16px;
                padding: 20px;
                margin-bottom: 20px;
            }

            .total-amount {
                font-size: 2rem;
                font-weight: 900;
                color: #22c55e;
            }

            /* =========================================================
               ORDER CARD
               ========================================================= */
            .order-card {
                background: rgba(255,255,255,0.05);
                border-radius: 16px;
                padding: 20px;
                margin-bottom: 15px;
                border: 1px solid rgba(255,255,255,0.1);
                transition: all 0.3s ease;
            }

            .order-card:hover {
                background: rgba(255,255,255,0.08);
                border-color: rgba(212,175,55,0.3);
                transform: translateY(-2px);
            }

            .refund-form {
                background: rgba(0,0,0,0.2);
                padding: 15px;
                border-radius: 12px;
                margin-top: 15px;
            }

            /* =========================================================
               MODAL (DARK / LUXURY)
               ========================================================= */
            .modal-content {
                background: rgba(15, 27, 51, 0.98);
                color: #e6ecff;
                border: 1px solid rgba(255,255,255,.08);
                border-radius: 18px;
                box-shadow: 0 18px 60px rgba(0,0,0,.55);
                overflow: hidden;
            }

            .modal-header,
            .modal-footer {
                border-color: rgba(255,255,255,.08) !important;
            }

            .modal-backdrop.show {
                opacity: .75;
            }

            .modal .btn {
                border-radius: 12px;
                font-weight: 800;
            }

            .modal .btn-secondary {
                background: rgba(148,163,184,.18);
                border: 1px solid rgba(148,163,184,.25);
                color: #e6ecff;
            }

            .modal .btn-secondary:hover {
                background: rgba(148,163,184,.26);
            }

            .modal .btn-success {
                background: linear-gradient(135deg, #22c55e, #16a34a);
                border: none;
                box-shadow: 0 6px 20px rgba(34,197,94,0.35);
            }

            .modal .btn-success:hover {
                box-shadow: 0 10px 30px rgba(34,197,94,0.45);
                transform: translateY(-1px);
            }

            /* =========================================================
               MODAL TABLE – BRIGHT TEXT FIX (Order, Amount, ...)
               ========================================================= */
            .modal .table.table-bordered {
                border-color: rgba(255,255,255,.08);
            }

            .modal .table.table-bordered th {
                color: #e6ecff !important;            /* ⭐ sáng rõ */
                background: rgba(255,255,255,.05) !important;
                font-weight: 800;
            }

            .modal .table.table-bordered td {
                color: #cbd5e1 !important;            /* ⭐ sáng vừa */
                background: rgba(255,255,255,.03) !important;
            }

            /* Giữ màu xanh cho Amount */
            .modal .table.table-bordered td.text-success {
                color: #22c55e !important;
            }

            /* =========================================================
               ALERT INSIDE MODAL
               ========================================================= */
            .modal .alert-warning {
                background: rgba(251,191,36,.12);
                border: 1px solid rgba(251,191,36,.25);
                color: #fbbf24;
                border-radius: 14px;
            }

        </style>
    </head>
    <body>
        <div class="admin-wrap">
            <aside class="sidebar">
                <div class="brand">
                    <div class="logo"><i class="fa-solid fa-masks-theater"></i></div>
                    <div>
                        <div class="title">Theater Admin</div>
                        <small>Refund Processing</small>
                    </div>
                </div>
                <hr style="border-color: var(--line);">
                <div class="px-2">
                    <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:900;">
                        Quick actions
                    </div>
                    <div class="mt-2 d-grid gap-2">
                        <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/show"
                           style="border-radius:14px;">
                            <i class="fa-solid fa-arrow-left"></i> Back to show
                        </a>
                    </div>
                </div>
            </aside>

            <main class="content">
                <div class="topbar">
                    <div class="page-h">
                        <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px;
                             background:rgba(239,68,68,.15); border:1px solid rgba(239,68,68,.3);">
                            <i class="fa-solid fa-circle-exclamation" style="color: #ef4444;"></i>
                        </div>
                        <div>
                            <h1>Process Refunds for Cancelled Shows</h1>
                            <div class="crumb">Admin / Refund Management / Show Cancelled</div>
                        </div>
                    </div>
                </div>

                <%-- SUCCESS/ERROR MESSAGES --%>
                <c:if test="${not empty sessionScope.success}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="fa-solid fa-circle-check"></i> ${sessionScope.success}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="success" scope="session"/>
                </c:if>

                <c:if test="${not empty sessionScope.error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fa-solid fa-triangle-exclamation"></i> ${sessionScope.error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                    <c:remove var="error" scope="session"/>
                </c:if>

                <%-- CANCELLED SHOW NOTICE --%>
                <c:if test="${not empty cancelledShows}">
                    <div class="alert-banner">
                        <h3>
                            <i class="fa-solid fa-triangle-exclamation"></i>
                            Cancelled shows: ${cancelledShows.size()} show(s)
                        </h3>
                        <p style="margin: 5px 0;">
                            <c:forEach var="show" items="${cancelledShows}" varStatus="status">
                                <strong>${show.showName}</strong><c:if test="${!status.last}">, </c:if>
                            </c:forEach>
                        </p>
                    </div>
                </c:if>

                <%-- TOTAL AMOUNT TO REFUND --%>
                <c:if test="${not empty affectedOrders}">
                    <div class="total-box">
                        <div class="row align-items-center">
                            <div class="col-md-6">
                                <h5 class="mb-2" style="color: #fff; font-weight: 700;">
                                    <i class="fa-solid fa-money-bill-wave me-2"></i>
                                    Total amount to refund
                                </h5>
                                <div class="total-amount">
                                    <fmt:formatNumber value="${totalRefundAmount}" type="number" maxFractionDigits="0"/> VND
                                </div>
                                <p style="color: #94a3b8; margin: 5px 0 0 0;">
                                    Orders: <strong>${affectedOrders.size()}</strong>
                                </p>
                            </div>
                            <div class="col-md-6 text-end">
                                <button type="button" class="btn btn-success btn-lg fw-bold"
                                        data-bs-toggle="modal" data-bs-target="#approveAllModal"
                                        style="border-radius: 14px;">
                                    <i class="fa-solid fa-check-double me-2"></i>
                                    Approve all (${affectedOrders.size()} orders)
                                </button>
                            </div>
                        </div>
                    </div>
                </c:if>

                <%-- LIST OF ORDERS TO REFUND --%>
                <c:choose>
                    <c:when test="${empty affectedOrders}">
                        <div class="panel text-center" style="padding: 80px 20px;">
                            <i class="fa-solid fa-circle-check" style="font-size: 4em; color: #22c55e; margin-bottom: 20px;"></i>
                            <h4 style="color: #fff; font-weight: 700;">No orders to process</h4>
                            <p style="color: #94a3b8;">All affected orders have been refunded.</p>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="panel">
                            <h5 class="mb-4" style="font-weight: 900;">
                                <i class="fa-solid fa-list me-2"></i>
                                Order list to process
                            </h5>

                            <c:forEach var="order" items="${affectedOrders}">
                                <c:set var="firstDetail" value="${order.orderDetailCollection[0]}" />

                                <div class="order-card">
                                    <div class="row align-items-center">
                                        <div class="col-md-8">
                                            <h6 style="color: #fff; font-weight: 700; margin-bottom: 10px;">
                                                <i class="fa-solid fa-hashtag"></i> Order #${order.orderID}
                                            </h6>

                                            <div style="font-size: 0.9rem; color: #94a3b8; margin-bottom: 8px;">
                                                <i class="fa-solid fa-user me-2"></i>
                                                <strong>${order.userID.fullName}</strong> - ${order.userID.email}
                                            </div>

                                            <div style="font-size: 0.9rem; color: #94a3b8; margin-bottom: 8px;">
                                                <i class="fa-solid fa-clapperboard me-2"></i>
                                                <strong>${firstDetail.scheduleID.showID.showName}</strong>
                                            </div>

                                            <div style="font-size: 0.9rem; color: #94a3b8;">
                                                <i class="fa-solid fa-calendar me-2"></i>
                                                Showtime:
                                                <fmt:formatDate value="${firstDetail.scheduleID.showTime}" pattern="HH:mm dd/MM/yyyy"/>
                                            </div>

                                            <div style="font-size: 0.9rem; color: #fbbf24; margin-top: 8px;">
                                                <i class="fa-solid fa-triangle-exclamation me-2"></i>
                                                ${order.showCancelledReason}
                                            </div>
                                        </div>

                                        <div class="col-md-4 text-end">
                                            <div style="font-size: 1.5rem; color: #22c55e; font-weight: 900; margin-bottom: 10px;">
                                                <fmt:formatNumber value="${order.finalAmount}" type="number" maxFractionDigits="0"/> ₫
                                            </div>

                                            <button type="button" class="btn btn-warning fw-bold w-100"
                                                    data-bs-toggle="collapse"
                                                    data-bs-target="#refundForm-${order.orderID}"
                                                    style="border-radius: 10px;">
                                                <i class="fa-solid fa-hand-holding-dollar me-2"></i>
                                                Approve refund
                                            </button>
                                        </div>
                                    </div>

                                    <%-- APPROVE REFUND FORM --%>
                                    <div class="collapse refund-form" id="refundForm-${order.orderID}">
                                        <form id="refundFormReal-${order.orderID}"
                                              action="${pageContext.request.contextPath}/admin/show/show-cancelled-refunds"
                                              method="post">
                                            <input type="hidden" name="action" value="approveRefund">
                                            <input type="hidden" name="orderId" value="${order.orderID}">

                                            <div class="row g-3">
                                                <!-- ✅ REFUND AMOUNT - HIGHLIGHTED -->
                                                <div class="col-md-12">
                                                    <label class="form-label fw-bold" style="color: #e6ecff; font-size: 0.9rem;">
                                                        <i class="fa-solid fa-sack-dollar me-2"></i>Refund amount
                                                    </label>

                                                    <div style="background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
                                                         border-radius: 16px;
                                                         padding: 25px;
                                                         border: 2px solid rgba(255,255,255,0.2);
                                                         box-shadow: 0 10px 30px rgba(34,197,94,0.4);
                                                         position: relative;
                                                         overflow: hidden;">

                                                        <div style="position: absolute;
                                                             top: -20px;
                                                             right: -20px;
                                                             width: 100px;
                                                             height: 100px;
                                                             background: rgba(255,255,255,0.1);
                                                             border-radius: 50%;
                                                             filter: blur(20px);"></div>

                                                        <div class="d-flex justify-content-between align-items-center" style="position: relative; z-index: 1;">
                                                            <div>
                                                                <div style="color: rgba(255,255,255,0.9);
                                                                     font-size: 0.85rem;
                                                                     font-weight: 600;
                                                                     margin-bottom: 8px;">
                                                                    💰 REFUND 100% OF THE ORDER VALUE
                                                                </div>
                                                                <div style="color: white;
                                                                     font-size: 2.2rem;
                                                                     font-weight: 900;
                                                                     line-height: 1;
                                                                     text-shadow: 0 2px 10px rgba(0,0,0,0.2);">
                                                                    <fmt:formatNumber value="${order.finalAmount}" type="number" maxFractionDigits="0"/> ₫
                                                                </div>
                                                            </div>

                                                            <div style="width: 70px;
                                                                 height: 70px;
                                                                 background: rgba(255,255,255,0.2);
                                                                 border-radius: 50%;
                                                                 display: grid;
                                                                 place-items: center;
                                                                 backdrop-filter: blur(10px);">
                                                                <i class="fa-solid fa-hand-holding-dollar"
                                                                   style="font-size: 2rem; color: white;"></i>
                                                            </div>
                                                        </div>

                                                        <input type="hidden" name="refundAmount" value="${order.finalAmount}">
                                                    </div>

                                                    <small style="color: #94a3b8; margin-top: 8px; display: block;">
                                                        <i class="fa-solid fa-info-circle me-1"></i>
                                                        The refund amount is fixed at 100% of the order value
                                                    </small>
                                                </div>

                                                <!-- ADMIN NOTE -->
                                                <div class="col-md-12">
                                                    <label class="form-label fw-bold" style="color: #e6ecff;">
                                                        <i class="fa-solid fa-note-sticky me-2"></i>
                                                        Admin note (optional)
                                                    </label>
                                                    <textarea name="adminNote"
                                                              class="form-control"
                                                              rows="3"
                                                              placeholder="e.g., Refund 100% + give a 50k voucher for the next booking"
                                                              style="border-radius: 12px;
                                                              background-color: rgba(255,255,255,0.05);
                                                              border: 1px solid rgba(255,255,255,0.1);
                                                              color: #e6ecff;
                                                              resize: none;"></textarea>
                                                </div>

                                                <!-- ✅ CONFIRM BUTTON -> OPEN MODAL (NO localhost confirm) -->
                                                <div class="col-12">
                                                    <button type="button"
                                                            class="btn btn-success fw-bold w-100 js-open-confirm"
                                                            data-bs-toggle="modal"
                                                            data-bs-target="#confirmRefundModal"
                                                            data-form-id="refundFormReal-${order.orderID}"
                                                            data-order-id="${order.orderID}"
                                                            data-amount="<fmt:formatNumber value='${order.finalAmount}' type='number' maxFractionDigits='0'/>"
                                                            style="border-radius: 12px;
                                                            padding: 14px;
                                                            font-size: 1.05rem;
                                                            background: linear-gradient(135deg, #22c55e, #16a34a);
                                                            border: none;
                                                            box-shadow: 0 6px 20px rgba(34,197,94,0.4);
                                                            transition: all 0.3s ease;">
                                                        <i class="fa-solid fa-circle-check me-2"></i>
                                                        Confirm refund
                                                    </button>
                                                </div>
                                            </div>
                                        </form>
                                    </div>

                                </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </main>
        </div>

        <!-- ===================================================
             ✅ MODAL CONFIRM REFUND (REPLACE localhost confirm)
             =================================================== -->
        <div class="modal fade" id="confirmRefundModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title fw-bold">
                            <i class="fa-solid fa-shield-heart me-2" style="color:#22c55e;"></i>
                            Confirm refund
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="alert alert-warning mb-3" style="background: rgba(251,191,36,.12); border:1px solid rgba(251,191,36,.25); color:#fbbf24;">
                            <i class="fa-solid fa-triangle-exclamation me-2"></i>
                            This action will refund <strong>100%</strong> of the order value.
                        </div>

                        <table class="table table-bordered mb-0">
                            <tr>
                                <th style="width:40%;">Order</th>
                                <td class="fw-bold" id="mRefundOrder">#</td>
                            </tr>
                            <tr>
                                <th>Amount</th>
                                <td class="fw-bold text-success" id="mRefundAmount">0 ₫</td>
                            </tr>
                        </table>

                        <input type="hidden" id="mRefundFormId" value="">
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fa-solid fa-xmark me-1"></i> Cancel
                        </button>
                        <button type="button" class="btn btn-success" id="btnConfirmRefundNow">
                            <i class="fa-solid fa-check me-1"></i> Yes, refund
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <%-- APPROVE ALL MODAL (GIỮ NGUYÊN + CSS ĐÃ ĐỒNG BỘ) --%>
        <div class="modal fade" id="approveAllModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title fw-bold">
                            <i class="fa-solid fa-check-double me-2" style="color:#22c55e;"></i>
                            Confirm approve all
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-warning mb-3" style="background: rgba(251,191,36,.12); border:1px solid rgba(251,191,36,.25); color:#fbbf24;">
                            <i class="fa-solid fa-triangle-exclamation me-2"></i>
                            <strong>Note:</strong> This action will refund 100% for <strong>${affectedOrders.size()}</strong> order(s).
                        </div>

                        <table class="table table-bordered mb-0">
                            <tr>
                                <th>Number of orders</th>
                                <td class="fw-bold">${affectedOrders.size()}</td>
                            </tr>
                            <tr>
                                <th>Total refund</th>
                                <td class="fw-bold text-success">
                                    <fmt:formatNumber value="${totalRefundAmount}" type="number" maxFractionDigits="0"/> VND
                                </td>
                            </tr>
                        </table>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="fa-solid fa-xmark me-1"></i> Cancel
                        </button>
                        <form action="${pageContext.request.contextPath}/admin/show/show-cancelled-refunds"
                              method="post" style="display: inline;">
                            <input type="hidden" name="action" value="approveAll">
                            <button type="submit" class="btn btn-success">
                                <i class="fa-solid fa-check me-1"></i> Confirm approve all
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // ✅ Wire modal confirm -> submit đúng form tương ứng
            (function () {
                const confirmModalEl = document.getElementById('confirmRefundModal');
                if (!confirmModalEl)
                    return;

                confirmModalEl.addEventListener('show.bs.modal', function (event) {
                    const btn = event.relatedTarget;
                    if (!btn)
                        return;

                    const formId = btn.getAttribute('data-form-id');
                    const orderId = btn.getAttribute('data-order-id');
                    const amount = btn.getAttribute('data-amount');

                    document.getElementById('mRefundFormId').value = formId || '';
                    document.getElementById('mRefundOrder').textContent = orderId ? ('#' + orderId) : '#';
                    document.getElementById('mRefundAmount').textContent = (amount ? amount : '0') + ' ₫';
                });

                document.getElementById('btnConfirmRefundNow').addEventListener('click', function () {
                    const formId = document.getElementById('mRefundFormId').value;
                    const form = formId ? document.getElementById(formId) : null;

                    if (form) {
                        form.submit();
                    } else {
                        // fallback: đóng modal nếu không tìm thấy form
                        const modal = bootstrap.Modal.getInstance(confirmModalEl);
                        if (modal)
                            modal.hide();
                    }
                });
            })();
        </script>
    </body>
</html>
