<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="${not empty sessionScope['javax.servlet.jsp.jstl.fmt.locale.session'] ? sessionScope['javax.servlet.jsp.jstl.fmt.locale.session'] : 'vi'}">
    <head>
        <meta charset="UTF-8">
        <fmt:setBundle basename="i18n.messages" />
        <title><fmt:message key="mytickets.page_title"/></title>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;600&family=Playfair+Display:ital,wght@0,700;1,600&display=swap" rel="stylesheet">

        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/my-ticket.css">

        <style>
            /* ===== BANNER CẢNH BÁO SHOW HỦY ===== */
            .alert-banner {
                background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
                color: white;
                padding: 20px 25px;
                border-radius: 12px;
                margin-bottom: 25px;
                border: 2px solid rgba(255,255,255,0.2);
                box-shadow: 0 10px 30px rgba(231,76,60,0.4);
            }

            .alert-banner h3 {
                margin: 0 0 10px 0;
                font-size: 1.3rem;
                font-family: 'Playfair Display', serif;
            }

            .alert-banner p {
                margin: 5px 0;
                font-size: 0.95rem;
                opacity: 0.95;
            }

            /* ===== BADGE SHOW HỦY ===== */
            .show-cancelled-badge {
                background: #e74c3c;
                color: white;
                padding: 5px 12px;
                border-radius: 4px;
                font-size: 0.75rem;
                font-weight: bold;
                display: inline-block;
                animation: blink 1.5s infinite;
            }

            @keyframes blink {
                0%, 100% { opacity: 1; }
                50% { opacity: 0.7; }
            }

            /* ===== THÔNG BÁO TRONG TICKET ===== */
            .show-cancelled-notice {
                background: rgba(231,76,60,0.1);
                border-left: 4px solid #e74c3c;
                padding: 12px 15px;
                margin: 10px 0;
                border-radius: 4px;
            }

            .show-cancelled-notice strong {
                color: #e74c3c;
                display: block;
                margin-bottom: 5px;
            }

            .show-cancelled-notice p {
                margin: 5px 0;
                font-size: 0.9rem;
                color: #555;
            }

            .refund-success {
                background: rgba(46,204,113,0.1);
                border-left: 4px solid #2ecc71;
                padding: 12px 15px;
                margin: 10px 0;
                border-radius: 4px;
                color: #27ae60;
            }
        </style>
    </head>
    <body>

        <div class="container">
            <div class="page-header">
                <h1><fmt:message key="mytickets.heading"/></h1>
                <a href="${pageContext.request.contextPath}/" class="home-btn">
                    <i class="fa-solid fa-arrow-left"></i> <fmt:message key="mytickets.back_home"/>
                </a>
            </div>

            <%-- ===== SUCCESS/ERROR MESSAGES ===== --%>
            <c:if test="${not empty sessionScope.success}">
                <div style="background: rgba(46, 204, 113, 0.2); color: #2ecc71; padding: 15px; border-radius: 8px; margin-bottom: 20px; border: 1px solid #2ecc71;">
                    <i class="fa-solid fa-check-circle"></i> ${sessionScope.success}
                </div>
                <c:remove var="success" scope="session"/>
            </c:if>

            <c:if test="${not empty sessionScope.error}">
                <div style="background: rgba(231, 76, 60, 0.2); color: #e74c3c; padding: 15px; border-radius: 8px; margin-bottom: 20px; border: 1px solid #e74c3c;">
                    <i class="fa-solid fa-times-circle"></i> ${sessionScope.error}
                </div>
                <c:remove var="error" scope="session"/>
            </c:if>

            <%-- ===== BANNER CẢNH BÁO (NẾU CÓ VÉ BỊ ẢNH HƯỞNG) ===== --%>
            <c:if test="${affectedCount > 0}">
                <div class="alert-banner">
                    <h3>
                        <i class="fa-solid fa-circle-exclamation"></i>
                        <fmt:message key="mytickets.alert.important_title"/>
                    </h3>
                    <p>
                        <fmt:message key="mytickets.alert.affected_prefix"/>
                        <strong>${affectedCount}</strong>
                        <fmt:message key="mytickets.alert.affected_suffix"/>
                    </p>
                    <p style="margin-top: 10px;">
                        <i class="fa-solid fa-headset"></i>
                        <fmt:message key="mytickets.alert.support_24h"/>
                    </p>
                    <p style="font-size: 0.85rem; opacity: 0.9; margin-top: 8px;">
                        <fmt:message key="mytickets.alert.hotline"/>: <strong>1900-xxxx</strong> |
                        <fmt:message key="mytickets.alert.email"/>: <strong>support@bookingstage.com</strong>
                    </p>
                </div>
            </c:if>

            <div class="ticket-list" id="ticketList">
                <c:choose>
                    <c:when test="${empty orders}">
                        <div style="text-align: center; padding: 80px 20px; color: #777;">
                            <i class="fa-solid fa-film" style="font-size: 4em; margin-bottom: 25px; opacity: 0.3; color: var(--gold-primary);"></i>
                            <h3 style="font-family: 'Playfair Display'; color: #ccc;"><fmt:message key="mytickets.empty_title"/></h3>
                            <a href="${pageContext.request.contextPath}/"
                               style="display: inline-block; padding: 12px 30px; background: var(--gold-gradient); color: #000; text-decoration: none; border-radius: 50px; font-weight: bold; margin-top: 20px;">
                               <fmt:message key="mytickets.book_now"/>
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <jsp:useBean id="now" class="java.util.Date" />

                        <c:forEach var="order" items="${orders}">
                            <c:set var="firstDetail" value="${order.orderDetailCollection[0]}" />
                            <c:set var="showStatus" value="${firstDetail.scheduleID.showID.status}" />
                            <c:set var="isShowCancelled" value="${showStatus == 'Cancelled'}" />

                            <c:set var="originalTotal" value="0" />
                            <c:forEach var="detail" items="${order.orderDetailCollection}">
                                <c:set var="originalTotal" value="${originalTotal + detail.price}" />
                            </c:forEach>

                            <c:set var="showTimeMillis" value="${firstDetail.scheduleID.showTime.time}" />
                            <c:set var="nowMillis" value="${now.time}" />
                            <c:set var="diffMinutes" value="${(showTimeMillis - nowMillis) / (1000 * 60)}" />

                            <c:set var="seatListString" value="" />
                            <c:set var="hasBrokenSeat" value="false" />

                            <c:forEach var="detail" items="${order.orderDetailCollection}" varStatus="loop">
                                <c:set var="seatListString" value="${seatListString}${detail.seatID.seatNumber}${!loop.last ? ', ' : ''}" />
                                <%-- ✅ KIỂM TRA GHẾ CÓ BẢO TRÌ KHÔNG --%>
                                <c:if test="${!detail.seatID.isActive}">
                                    <c:set var="hasBrokenSeat" value="true" />
                                </c:if>
                            </c:forEach>

                            <c:set var="qrDate">
                                <fmt:formatDate value="${firstDetail.scheduleID.showTime}" pattern="dd/MM/yyyy HH:mm"/>
                            </c:set>
                            <c:set var="isoShowTime">
                                <fmt:formatDate value="${firstDetail.scheduleID.showTime}" pattern="yyyy-MM-dd'T'HH:mm:ss"/>
                            </c:set>

                            <c:set var="rawQrString" value="#${firstDetail.scheduleID.scheduleID}TICKET-${order.orderID}-${firstDetail.orderDetailID} ${firstDetail.scheduleID.showID.showName} ${qrDate} ${firstDetail.seatID.seatNumber} ${sessionScope.user.fullName} VALID" />

                            <c:url value="https://api.qrserver.com/v1/create-qr-code/" var="encodedQrUrl">
                                <c:param name="size" value="160x160"/>
                                <c:param name="charset-source" value="UTF-8"/>
                                <c:param name="data" value="${rawQrString}"/>
                            </c:url>

                            <div class="ticket-card">
                                <%-- ===== ✅ BADGE VÉ BỊ ẢNH HƯỞNG ===== --%>
                                <c:if test="${isShowCancelled && order.status == 'CONFIRMED' &&
                                              (order.showCancelledRefund == null || order.showCancelledRefund == 0)}">
                                      <div style="position: absolute; top: 10px; right: 10px; z-index: 10;">
                                          <span class="show-cancelled-badge">
                                              <i class="fa-solid fa-triangle-exclamation"></i> <fmt:message key="mytickets.badge.show_cancelled"/>
                                          </span>
                                      </div>
                                </c:if>

                                <div class="ticket-accent"></div>
                                <div class="ticket-content">
                                    <div class="ticket-info">
                                        <c:if test="${order.status == 'CONFIRMED' && !isShowCancelled}">
                                            <c:if test="${diffMinutes <= 0 && diffMinutes > -120}">
                                                <div class="badge-live" style="background: #2ecc71; color: white; padding: 4px 10px; border-radius: 4px; font-size: 0.8em; font-weight: bold; display: inline-block; margin-bottom: 5px;">
                                                    <i class="fa-solid fa-video"></i> <fmt:message key="mytickets.badge.live"/>
                                                </div>
                                            </c:if>
                                        </c:if>

                                        <h3>${firstDetail.scheduleID.showID.showName}</h3>

                                        <div class="meta-row">
                                            <span class="meta-item">
                                                <i class="fa-regular fa-clock"></i>
                                                <fmt:formatDate value="${firstDetail.scheduleID.showTime}" pattern="HH:mm dd/MM/yyyy"/>
                                            </span>
                                            <span class="meta-item">
                                                <i class="fa-solid fa-chair"></i> ${seatListString}
                                            </span>
                                            <span class="meta-item">
                                                <i class="fa-solid fa-hashtag"></i> #${order.orderID}
                                            </span>
                                        </div>

                                        <%-- ===== THÔNG BÁO SHOW HỦY (CHỈ HIỆN NẾU CHƯA CHIẾU) ===== --%>
                                        <c:if test="${isShowCancelled && order.status == 'CONFIRMED' && diffMinutes > 0}">
                                            <c:choose>
                                                <c:when test="${order.showCancelledRefund != null && order.showCancelledRefund > 0}">
                                                    <div class="refund-success">
                                                        <i class="fa-solid fa-circle-check"></i>
                                                        <strong><fmt:message key="mytickets.refund.success_title"/></strong>
                                                        <p style="margin: 5px 0 0 0; font-size: 0.9rem;">
                                                            <fmt:message key="mytickets.refund.amount"/>:
                                                            <strong><fmt:formatNumber value="${order.showCancelledRefund}" type="number" maxFractionDigits="0"/>đ</strong>
                                                            <c:if test="${not empty order.showCancelledReason}">
                                                                <br><fmt:message key="mytickets.refund.reason"/>: ${order.showCancelledReason}
                                                            </c:if>
                                                        </p>
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="show-cancelled-notice">
                                                        <strong>
                                                            <i class="fa-solid fa-circle-exclamation"></i>
                                                            <fmt:message key="mytickets.cancelled.notice_title"/>
                                                        </strong>
                                                        <p>
                                                            <fmt:message key="mytickets.refund.reason"/>: ${order.showCancelledReason}
                                                        </p>
                                                        <p style="margin-top: 8px; font-weight: 500;">
                                                            <i class="fa-solid fa-phone"></i>
                                                            <fmt:message key="mytickets.cancelled.support_24h_short"/>
                                                        </p>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>

                                        <%-- ✅ SHOW_CANCELLED: Đã hoàn tiền xong --%>
                                        <c:if test="${order.status == 'CANCELLED' && order.showCancelledRefund != null && order.showCancelledRefund > 0}">
                                            <div class="refund-success">
                                                <i class="fa-solid fa-circle-check"></i>
                                                <strong><fmt:message key="mytickets.refund.done_due_cancelled"/></strong>
                                                <p style="margin: 5px 0 0 0; font-size: 0.9rem;">
                                                    <fmt:message key="mytickets.refund.amount"/>:
                                                    <strong><fmt:formatNumber value="${order.showCancelledRefund}" type="number" maxFractionDigits="0"/>đ</strong>
                                                    <c:if test="${not empty order.adminNote}">
                                                        <br><i class="fa-solid fa-comment-dots"></i> <fmt:message key="mytickets.note"/>: ${order.adminNote}
                                                    </c:if>
                                                </p>
                                            </div>
                                        </c:if>

                                        <%-- ✅ LOGIC HIỂN THỊ TRẠNG THÁI GHẾ --%>
                                        <c:if test="${order.status == 'CONFIRMED' && !isShowCancelled}">
                                            <c:choose>
                                                <%-- ✅ CÓ GHẾ BẢO TRÌ --%>
                                                <c:when test="${hasBrokenSeat && diffMinutes > 0}">
                                                    <c:choose>
                                                        <%-- Đang chờ xử lý --%>
                                                        <c:when test="${order.seatChangeStatus == 'PENDING'}">
                                                            <div class="seat-pending">
                                                                <i class="fa-solid fa-clock"></i>
                                                                <strong><fmt:message key="mytickets.seat.pending_title"/></strong>
                                                                <div class="warning-text">
                                                                    <fmt:message key="mytickets.seat.pending_desc"/>
                                                                </div>
                                                            </div>
                                                        </c:when>

                                                        <%-- Mặc định --%>
                                                        <c:otherwise>
                                                            <div class="seat-warning">
                                                                <i class="fa-solid fa-triangle-exclamation"></i>
                                                                <strong><fmt:message key="mytickets.seat.warning_title"/></strong>
                                                                <fmt:message key="mytickets.seat.warning_desc"/>
                                                                <div class="warning-text">
                                                                    <c:choose>
                                                                        <c:when test="${order.seatChangeStatus == 'REJECTED'}">
                                                                            <fmt:message key="mytickets.seat.rejected"/>
                                                                            <c:if test="${not empty order.adminNote}">
                                                                                <br><i class="fa-solid fa-comment-dots"></i> <em>${order.adminNote}</em>
                                                                            </c:if>
                                                                        </c:when>
                                                                        <c:when test="${order.seatChangeStatus == 'APPROVED'}">
                                                                            <fmt:message key="mytickets.seat.approved_but_broken_again"/>
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <fmt:message key="mytickets.seat.send_request"/>
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </div>
                                                            </div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </c:when>

                                                <%-- ✅ KHÔNG CÒN GHẾ BẢO TRÌ + ĐÃ DUYỆT --%>
                                                <c:when test="${!hasBrokenSeat && order.seatChangeStatus == 'APPROVED'}">
                                                    <div class="seat-success">
                                                        <i class="fa-solid fa-circle-check"></i>
                                                        <strong><fmt:message key="mytickets.seat.success_title"/></strong>
                                                        <c:if test="${not empty order.adminNote}">
                                                            <div class="admin-note">
                                                                <i class="fa-solid fa-comment-dots"></i> ${order.adminNote}
                                                            </div>
                                                        </c:if>
                                                    </div>
                                                </c:when>
                                            </c:choose>
                                        </c:if>
                                    </div>

                                    <div class="ticket-actions">
                                        <c:choose>
                                            <c:when test="${order.status == 'CANCELLED' && order.refundAmount != null && order.refundAmount > 0}">
                                                <div class="price-tag" style="color: #2ecc71;">
                                                    <i class="fa-solid fa-money-bill-wave"></i>
                                                    <fmt:formatNumber value="${order.refundAmount}" type="number" maxFractionDigits="0"/> đ
                                                </div>
                                                <small style="color: #2ecc71; font-size: 0.75rem; margin-top: -5px;">
                                                    <fmt:message key="mytickets.refund_label"/>
                                                </small>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="price-tag">
                                                    <fmt:formatNumber value="${order.finalAmount}" type="number" maxFractionDigits="0"/> đ
                                                </div>
                                            </c:otherwise>
                                        </c:choose>

                                        <c:choose>
                                            <c:when test="${order.status == 'CANCELLED'}">
                                                <span class="status-badge st-cancel"><fmt:message key="mytickets.status.cancelled"/></span>
                                            </c:when>
                                            <c:when test="${order.cancellationRequested}">
                                                <span class="status-badge st-pending"><fmt:message key="mytickets.status.pending_cancel"/></span>
                                            </c:when>
                                            <c:when test="${order.status == 'CONFIRMED'}">
                                                <c:if test="${!isShowCancelled}">
                                                    <button class="btn-view-ticket"
                                                            onclick="openViewTicketModal(
                                                                        '${firstDetail.scheduleID.showID.showName}',
                                                                        '<fmt:formatDate value="${firstDetail.scheduleID.showTime}" pattern="dd/MM/yyyy"/>',
                                                                        '<fmt:formatDate value="${firstDetail.scheduleID.showTime}" pattern="HH:mm"/>',
                                                                        '${seatListString}',
                                                                        '${order.orderDetailCollection.size()}',
                                                                        '${encodedQrUrl}',
                                                                        '${isoShowTime}'
                                                                        )">
                                                        <i class="fa-solid fa-ticket"></i> <fmt:message key="mytickets.btn.view_ticket"/>
                                                    </button>
                                                </c:if>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-badge st-pending"><fmt:message key="mytickets.status.processing"/></span>
                                            </c:otherwise>
                                        </c:choose>

                                        <c:if test="${order.status == 'CONFIRMED' && !isShowCancelled}">
                                            <%-- ✅ NÚT YÊU CẦU ĐỔI GHẾ --%>
                                            <c:if test="${hasBrokenSeat &&
                                                          diffMinutes > 0 &&
                                                          order.seatChangeStatus != 'PENDING'}">
                                                  <button class="btn-action btn-seat-change"
                                                          onclick="openSeatChangeModal(${order.orderID})">
                                                      <i class="fa-solid fa-sync"></i>
                                                      <c:choose>
                                                          <c:when test="${order.seatChangeStatus == 'REJECTED' || order.seatChangeStatus == 'APPROVED'}">
                                                              <fmt:message key="mytickets.btn.seat_change_again"/>
                                                          </c:when>
                                                          <c:otherwise>
                                                              <fmt:message key="mytickets.btn.seat_change"/>
                                                          </c:otherwise>
                                                      </c:choose>
                                                  </button>
                                            </c:if>

                                            <button class="btn-action btn-cancel-req"
                                                    onclick="openCancelModal(
                                                    ${order.orderID},
                                                    ${showTimeMillis},
                                                    ${originalTotal},
                                                    ${order.finalAmount},
                                                    ${order.discountAmount != null ? order.discountAmount : 0}
                                                        )">
                                                <fmt:message key="mytickets.btn.cancel"/>
                                            </button>

                                            <c:if test="${diffMinutes < 0}">
                                                <button class="btn-action btn-feedback"
                                                        onclick="openFeedbackModal(${firstDetail.scheduleID.scheduleID}, '${firstDetail.scheduleID.showID.showName}')">
                                                    <i class="fa-solid fa-star"></i> <fmt:message key="mytickets.btn.feedback"/>
                                                </button>
                                            </c:if>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </div>

            <div id="pagination" class="pagination"></div>
        </div>

        <%-- VIEW TICKET MODAL --%>
        <div id="viewTicketModal" class="modal">
            <div style="position: relative;">
                <div class="close-ticket" onclick="closeViewTicketModal()">&times;</div>
                <div class="ticket-visual">
                    <div class="ticket-top">
                        <div class="movie-title" id="tktShowName"><fmt:message key="mytickets.ticket.show_name_placeholder"/></div>
                        <div class="cinema-name"><fmt:message key="mytickets.ticket.theater_name"/></div>
                    </div>
                    <div class="ticket-body">
                        <div style="color: #555; font-size: 13px; margin-bottom: 10px; font-style: italic;">
                            <fmt:message key="mytickets.ticket.scan_hint"/>
                        </div>
                        <div class="qr-placeholder">
                            <img id="tktQrImage" src="" alt="<fmt:message key='mytickets.ticket.qr_alt'/>">
                        </div>
                        <div class="seat-info">
                            <div class="seat-box">
                                <div><fmt:message key="mytickets.ticket.label.date"/></div>
                                <div id="tktDate">--/--</div>
                            </div>
                            <div class="seat-box">
                                <div><fmt:message key="mytickets.ticket.label.time"/></div>
                                <div id="tktTime">--:--</div>
                            </div>
                            <div class="seat-box">
                                <div><fmt:message key="mytickets.ticket.label.count"/></div>
                                <div id="tktCount">0</div>
                            </div>
                        </div>
                        <div style="margin-top: 15px; font-size: 14px; font-weight: 600; color: #333;">
                            <fmt:message key="mytickets.ticket.label.seats"/>: <span id="tktSeats" style="color: #000;"></span>
                        </div>
                        <div class="countdown-box">
                            <div><fmt:message key="mytickets.ticket.countdown_title"/></div>
                            <div id="tktCountdown" class="countdown-timer">--:--:--</div>
                        </div>
                        <div style="margin-top: 10px; font-size: 11px; color: #aaa;">
                            <fmt:message key="mytickets.ticket.arrive_early"/>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%-- CANCEL MODAL --%>
        <div id="cancelModal" class="modal">
            <div class="cancel-content">
                <span onclick="closeCancelModal()" style="position:absolute; right:20px; top:15px; cursor:pointer; font-size:24px; color: #777;">&times;</span>
                <h3 style="color: #ff6b6b; margin-top:0; font-family: 'Playfair Display';">
                    ⚠️ <fmt:message key="mytickets.cancel.title"/>
                </h3>
                <div id="modalBody"></div>
                <form id="cancelForm" action="${pageContext.request.contextPath}/my-tickets" method="post" style="display:none;">
                    <input type="hidden" name="action" value="requestCancel">
                    <input type="hidden" name="orderId" id="modalOrderId">
                    <p style="margin-bottom:8px; color: #ccc;"><fmt:message key="mytickets.cancel.reason_label"/></p>
                    <textarea name="reason" placeholder="<fmt:message key='mytickets.cancel.reason_placeholder'/>" required></textarea>
                    <button type="submit" class="btn-confirm"><fmt:message key="mytickets.cancel.confirm"/></button>
                </form>
            </div>
        </div>

        <%-- ✅ SEAT CHANGE REQUEST MODAL --%>
        <div id="seatChangeModal" class="modal">
            <div class="cancel-content">
                <span onclick="closeSeatChangeModal()" style="position:absolute; right:20px; top:15px; cursor:pointer; font-size:24px; color: #777;">&times;</span>
                <h3 style="color: var(--gold-primary); margin-top:0; font-family: 'Playfair Display';">
                    <i class="fa-solid fa-sync"></i> <fmt:message key="mytickets.seat_change.title"/>
                </h3>
                <div style="background:rgba(212,175,55,0.1); padding:15px; border-radius:8px; margin-bottom:15px; border: 1px solid rgba(212,175,55,0.3);">
                    <p style="margin:0; color: #ccc; font-size: 0.9em;">
                        <i class="fa-solid fa-info-circle"></i>
                        <fmt:message key="mytickets.seat_change.hint"/>
                    </p>
                </div>
                <form id="seatChangeForm">
                    <input type="hidden" id="seatChangeOrderId" name="orderId">
                    <p style="margin-bottom:8px; color: #ccc;"><fmt:message key="mytickets.seat_change.reason_label"/></p>
                    <textarea name="reason" id="seatChangeReason"
                              placeholder="<fmt:message key='mytickets.seat_change.reason_placeholder'/>"
                              required
                              style="width: 100%; background: #111; border: 1px solid #444; color: white; padding: 10px; border-radius: 6px; resize: vertical; min-height: 100px;"></textarea>
                    <button type="submit" class="btn-confirm" style="margin-top: 15px;">
                        <i class="fa-solid fa-paper-plane"></i> <fmt:message key="mytickets.seat_change.send"/>
                    </button>
                </form>
                <div id="seatChangeMessage" style="display: none; margin-top: 15px; padding: 12px; border-radius: 6px; text-align: center;"></div>
            </div>
        </div>

        <%-- FEEDBACK MODAL --%>
        <div id="feedbackModal" class="modal">
            <div class="feedback-content">
                <span onclick="closeFeedbackModal()" style="position:absolute; right:20px; top:15px; cursor:pointer; font-size:24px; color: #777;">&times;</span>

                <div style="text-align: center; margin-bottom: 25px;">
                    <i class="fa-solid fa-star" style="font-size: 3em; color: var(--gold-primary); margin-bottom: 10px;"></i>
                    <h3 style="color: #fff; margin: 0; font-family: 'Playfair Display'; font-size: 1.8rem;">
                        <fmt:message key="mytickets.feedback.title"/>
                    </h3>
                    <p style="color: #888; font-size: 0.9rem; margin-top: 5px;" id="feedbackShowName"></p>
                </div>

                <form id="feedbackForm">
                    <input type="hidden" id="feedbackScheduleId" name="scheduleId">

                    <div style="text-align: center; margin-bottom: 25px;">
                        <div class="star-rating">
                            <i class="fa-solid fa-star" data-rating="1"></i>
                            <i class="fa-solid fa-star" data-rating="2"></i>
                            <i class="fa-solid fa-star" data-rating="3"></i>
                            <i class="fa-solid fa-star" data-rating="4"></i>
                            <i class="fa-solid fa-star" data-rating="5"></i>
                        </div>
                        <input type="hidden" id="feedbackRating" name="rating" value="5">
                        <p style="color: var(--gold-primary); margin-top: 10px; font-size: 0.9rem;" id="ratingText">
                            <fmt:message key="mytickets.feedback.excellent"/>
                        </p>
                    </div>

                    <div style="margin-bottom: 20px;">
                        <label style="color: #ccc; display: block; margin-bottom: 8px; font-size: 0.9rem;">
                            <fmt:message key="mytickets.feedback.share_label"/>
                        </label>
                        <textarea
                            name="comment"
                            id="feedbackComment"
                            placeholder="<fmt:message key='mytickets.feedback.placeholder'/>"
                            style="width: 100%; background: #111; border: 1px solid #444; color: white; padding: 12px; border-radius: 8px; min-height: 100px; font-family: inherit; resize: vertical;"
                            maxlength="500"
                        ></textarea>
                        <small style="color: #666; font-size: 0.8rem;"><fmt:message key="mytickets.feedback.max_chars"/></small>
                    </div>

                    <button type="submit" class="btn-submit-feedback">
                        <i class="fa-solid fa-paper-plane"></i> <fmt:message key="mytickets.feedback.send"/>
                    </button>
                </form>

                <div id="feedbackMessage" style="display: none; margin-top: 15px; padding: 12px; border-radius: 6px; text-align: center; font-size: 0.9rem;"></div>
            </div>
        </div>
<script>
  window.I18N_MY_TICKET = {
    locale: "${locale}",

    // Countdown
    countdownEnded: "<fmt:message key='myTicket.js.countdown.ended'/>", // ĐANG CHIẾU / ĐÃ KẾT THÚC

    // Cancel modal
    cancelVoucherTitle: "<fmt:message key='myTicket.js.cancel.voucher.title'/>",
    cancelVoucherDesc: "<fmt:message key='myTicket.js.cancel.voucher.desc'/>",
    cancelVoucherHotline: "<fmt:message key='myTicket.js.cancel.voucher.hotline'/>", // 1900-xxxx

    cancelNotAllowedTitle: "<fmt:message key='myTicket.js.cancel.notAllowed.title'/>",
    cancelNotAllowedDesc: "<fmt:message key='myTicket.js.cancel.notAllowed.desc'/>",

    paidLabel: "<fmt:message key='myTicket.js.cancel.paidLabel'/>",
    cancelFeeLabel: "<fmt:message key='myTicket.js.cancel.feeLabel'/>", // Phí hủy (30%):
    refundLabel: "<fmt:message key='myTicket.js.cancel.refundLabel'/>", // HOÀN LẠI:
    refundNote: "<fmt:message key='myTicket.js.cancel.refundNote'/>",   // *Tiền hoàn...

    // Rating texts
    rating1: "<fmt:message key='myTicket.js.rating.1'/>",
    rating2: "<fmt:message key='myTicket.js.rating.2'/>",
    rating3: "<fmt:message key='myTicket.js.rating.3'/>",
    rating4: "<fmt:message key='myTicket.js.rating.4'/>",
    rating5: "<fmt:message key='myTicket.js.rating.5'/>",
    ratingDefault: "<fmt:message key='myTicket.js.rating.default'/>",

    // Feedback submit button
    sending: "<fmt:message key='myTicket.js.sending'/>",           // Đang gửi...
    sendFeedback: "<fmt:message key='myTicket.js.sendFeedback'/>", // Gửi đánh giá
    connectionError: "<fmt:message key='myTicket.js.connectionError'/>", // Lỗi kết nối!

    // Seat change submit button
    sendRequest: "<fmt:message key='myTicket.js.sendRequest'/>" // Gửi yêu cầu
  };
</script>

        <script src="${pageContext.request.contextPath}/js/my-ticket.js"></script>
    </body>
</html>
