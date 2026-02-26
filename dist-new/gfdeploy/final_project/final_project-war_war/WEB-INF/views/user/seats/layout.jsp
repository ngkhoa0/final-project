<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%-- ✅ IMPORTANT: set locale + bundle để tránh lỗi fmt:message --%>
<fmt:setLocale value="${sessionScope.locale}" scope="session"/>
<fmt:setBundle basename="i18n.messages"/>

<!DOCTYPE html>
<html lang="${not empty sessionScope.locale ? sessionScope.locale : 'vi'}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="seats.page.title"/></title>

    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@400;600;700;800&family=Playfair+Display:ital,wght@0,400;0,700;1,400&family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/seat-layout.css">
</head>

<body>
<div class="fog-container">
    <div class="fog-img fog-img-first"></div>
    <div class="fog-img fog-img-second"></div>
</div>

<div class="container">



    <%-- ✅ i18n strings for JS (an toàn) --%>
    <script>
        window.I18N = window.I18N || {};
        window.I18N.seats = {
            pleaseLogin: "⚠️ <fmt:message key='seats.msg.pleaseLogin'/>",
            selectScheduleFirst: "⚠️ <fmt:message key='seats.msg.selectScheduleFirst'/>",
            seatNotAvailable: "❌ <fmt:message key='seats.msg.seatNotAvailable'/>"
        };
    </script>

    <div class="header-section">
        <a href="${pageContext.request.contextPath}/"
           class="btn-home-minimal"
           title="<fmt:message key='seats.btn.home.title'/>">
            <svg viewBox="0 0 24 24">
                <path d="M12 3L2 12h3v8h6v-6h2v6h6v-8h3L12 3z"/>
            </svg>
            <span><fmt:message key="seats.btn.home"/></span>
        </a>

        <div class="header-title-container">
            <span class="header-icon">🎭</span>
            <h2><fmt:message key="seats.header.title"/></h2>
        </div>

        <div class="header-right">
            <div id="cartTimer" class="timer-badge"
                 style="display:none; color: var(--gold-primary); font-weight:bold; font-family:'Courier New', monospace; font-size:18px;">
                ⏱️ <span id="timeRemaining">10:00</span>
            </div>

            <a href="${pageContext.request.contextPath}/cart" class="btn-cart">
                <fmt:message key="seats.cart"/> (${cartSize})
            </a>
        </div>
    </div>

    <div class="controls-area">
        <div class="schedule-selector">
            <strong style="font-family:'Cinzel', serif; color: var(--gold-primary); margin-right:10px; font-size:15px;">
                <fmt:message key="seats.label.showtime"/>
            </strong>

            <select id="scheduleSelect" onchange="changeSchedule()">
                <option value=""><fmt:message key="seats.select.placeholder"/></option>

                <c:forEach var="sc" items="${schedules}">
                    <c:set var="scStatus" value="${empty sc.status ? '' : fn:toLowerCase(sc.status)}"/>
                    <c:set var="showStatus" value="${empty sc.showID.status ? '' : fn:toLowerCase(sc.showID.status)}"/>

                    <%-- ✅ Skip cancelled schedules (and cancelled shows) --%>
                    <c:if test="${scStatus ne 'cancelled' and showStatus ne 'cancelled'}">
                        <option value="${sc.scheduleID}" ${sc.scheduleID == selectedScheduleId ? 'selected' : ''}>
                            ${sc.showID.showName} - <fmt:formatDate value="${sc.showTime}" pattern="HH:mm dd/MM"/>
                        </option>
                    </c:if>
                </c:forEach>
            </select>
        </div>

        <div class="legend">
            <div class="legend-item"><div class="box-sample bg-vip"></div> <fmt:message key="seats.legend.vip"/></div>
            <div class="legend-item"><div class="box-sample bg-norm"></div> <fmt:message key="seats.legend.normal"/></div>
            <div class="legend-item"><div class="box-sample bg-book"></div> <fmt:message key="seats.legend.sold"/></div>
            <div class="legend-item"><div class="box-sample bg-res"></div> <fmt:message key="seats.legend.hold"/></div>
            <div class="legend-item"><div class="box-sample bg-sel"></div> <fmt:message key="seats.legend.selected"/></div>
        </div>
    </div>

    <%-- 🔒 THÔNG BÁO KHÓA ĐẶT VÉ --%>
    <c:if test="${bookingLocked}">
        <div style="
            margin: 20px 0;
            padding: 15px 25px;
            background: rgba(220, 53, 69, 0.15);
            border-left: 5px solid #dc3545;
            border-radius: 4px;
            color: #fff;
            font-family: 'Roboto', sans-serif;
            font-size: 15px;
            font-weight: 500;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.5);
            backdrop-filter: blur(10px);
        ">
            ⚠️ ${bookingMessage}
        </div>
    </c:if>

    <div class="stadium-container">
        <div class="grid-layout">
            <div class="stage-center">
                <div class="stage-text"><fmt:message key="seats.stage.main"/></div>
            </div>

            <div class="seat-section area-left">
                <div class="section-title"><fmt:message key="seats.area.left"/></div>

                <c:forEach var="seat" items="${seatMap['LEFT']}">
                    <c:set var="stt" value=""/>
                    <c:if test="${bookedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="booked"/></c:if>
                    <c:if test="${reservedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="reserved"/></c:if>
                    <c:if test="${cartSeatIds.contains(seat.seatID)}"><c:set var="stt" value="in-cart"/></c:if>

                    <fmt:formatNumber value="${seat.price}" pattern="#,###" var="priceFmt"/>

                    <div class="seat ${seat.seatType == 'VIP' ? 'vip' : 'normal'} ${stt}"
                         onclick="selectSeat(this, '${seat.seatID}', '${seat.price}')"
                         data-booked="${stt == 'booked' || stt == 'reserved'}"
                         title="<fmt:message key='seats.tooltip'><fmt:param value='${seat.seatNumber}'/><fmt:param value='${priceFmt}'/></fmt:message>">
                        <span class="seat-txt">${seat.seatNumber}</span>
                    </div>
                </c:forEach>
            </div>

            <div class="seat-section area-top">
                <div class="section-title"><fmt:message key="seats.area.centerVip"/></div>

                <c:forEach var="seat" items="${seatMap['TOP']}">
                    <c:set var="stt" value=""/>
                    <c:if test="${bookedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="booked"/></c:if>
                    <c:if test="${reservedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="reserved"/></c:if>
                    <c:if test="${cartSeatIds.contains(seat.seatID)}"><c:set var="stt" value="in-cart"/></c:if>

                    <fmt:formatNumber value="${seat.price}" pattern="#,###" var="priceFmt"/>

                    <div class="seat ${seat.seatType == 'VIP' ? 'vip' : 'normal'} ${stt}"
                         onclick="selectSeat(this, '${seat.seatID}', '${seat.price}')"
                         data-booked="${stt == 'booked' || stt == 'reserved'}"
                         title="<fmt:message key='seats.tooltip'><fmt:param value='${seat.seatNumber}'/><fmt:param value='${priceFmt}'/></fmt:message>">
                        <span class="seat-txt">${seat.seatNumber}</span>
                    </div>
                </c:forEach>
            </div>

            <div class="seat-section area-right">
                <div class="section-title"><fmt:message key="seats.area.right"/></div>

                <c:forEach var="seat" items="${seatMap['RIGHT']}">
                    <c:set var="stt" value=""/>
                    <c:if test="${bookedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="booked"/></c:if>
                    <c:if test="${reservedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="reserved"/></c:if>
                    <c:if test="${cartSeatIds.contains(seat.seatID)}"><c:set var="stt" value="in-cart"/></c:if>

                    <fmt:formatNumber value="${seat.price}" pattern="#,###" var="priceFmt"/>

                    <div class="seat ${seat.seatType == 'VIP' ? 'vip' : 'normal'} ${stt}"
                         onclick="selectSeat(this, '${seat.seatID}', '${seat.price}')"
                         data-booked="${stt == 'booked' || stt == 'reserved'}"
                         title="<fmt:message key='seats.tooltip'><fmt:param value='${seat.seatNumber}'/><fmt:param value='${priceFmt}'/></fmt:message>">
                        <span class="seat-txt">${seat.seatNumber}</span>
                    </div>
                </c:forEach>
            </div>

            <div class="seat-section area-bottom">
                <div class="section-title"><fmt:message key="seats.area.balcony"/></div>

                <c:forEach var="seat" items="${seatMap['BOTTOM']}">
                    <c:set var="stt" value=""/>
                    <c:if test="${bookedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="booked"/></c:if>
                    <c:if test="${reservedSeatIds.contains(seat.seatID)}"><c:set var="stt" value="reserved"/></c:if>
                    <c:if test="${cartSeatIds.contains(seat.seatID)}"><c:set var="stt" value="in-cart"/></c:if>

                    <fmt:formatNumber value="${seat.price}" pattern="#,###" var="priceFmt"/>

                    <div class="seat ${seat.seatType == 'VIP' ? 'vip' : 'normal'} ${stt}"
                         onclick="selectSeat(this, '${seat.seatID}', '${seat.price}')"
                         data-booked="${stt == 'booked' || stt == 'reserved'}"
                         title="<fmt:message key='seats.tooltip'><fmt:param value='${seat.seatNumber}'/><fmt:param value='${priceFmt}'/></fmt:message>">
                        <span class="seat-txt">${seat.seatNumber}</span>
                    </div>
                </c:forEach>
            </div>

        </div>
    </div>
</div>

<div id="notification" class="notification"></div>

<form id="bookingForm" method="POST" action="${pageContext.request.contextPath}/cart" style="display:none;">
    <input type="hidden" name="action" value="add">
    <input type="hidden" name="seatId" id="inputSeatId">
    <input type="hidden" name="scheduleId" id="inputScheduleId">
    <input type="hidden" name="price" id="inputPrice">
</form>
    <%-- ✅ i18n strings for seat-layout.js (đúng key seats.xxx) --%>
<fmt:message key="seats.pleaseLogin" var="mPleaseLogin"/>
<fmt:message key="seats.selectScheduleFirst" var="mSelectScheduleFirst"/>
<fmt:message key="seats.seatNotAvailable" var="mSeatNotAvailable"/>
<fmt:message key="seats.expiredRemoved" var="mExpiredRemoved"/>
<fmt:message key="seats.only30s" var="mOnly30s"/>
<fmt:message key="seats.only10s" var="mOnly10s"/>
<fmt:message key="seats.timeoutUpdating" var="mTimeoutUpdating"/>
<fmt:message key="seats.lockedPrefix" var="mLockedPrefix"/>
<fmt:message key="seats.expiredClearedCount" var="mExpiredClearedCount"/>

<script>
  window.I18N = window.I18N || {};
  window.I18N.seats = {
    pleaseLogin: "${mPleaseLogin}",
    selectScheduleFirst: "${mSelectScheduleFirst}",
    seatNotAvailable: "${mSeatNotAvailable}",
    expiredRemoved: "${mExpiredRemoved}",
    only30s: "${mOnly30s}",
    only10s: "${mOnly10s}",
    timeoutUpdating: "${mTimeoutUpdating}",
    lockedPrefix: "${mLockedPrefix}",
    expiredClearedCount: "${mExpiredClearedCount}"
  };
</script>
<%-- ✅ Link JS riêng --%>
<script src="${pageContext.request.contextPath}/js/seat-layout.js"></script>

<script>
    // Cart size
    cartSize = ${cartSize != null ? cartSize : 0};
    
    <%-- 🔥 PHẦN MỚI: Tính thời gian còn lại từ reservation --%>
    <c:if test="${not empty oldestReservationTime}">
        // Thời gian đặt ghế đầu tiên (milliseconds từ epoch)
        const reservedAt = ${oldestReservationTime};
        const now = new Date().getTime();
        const elapsed = now - reservedAt;
        const timeoutMs = 1 * 60 * 1000; // 10 phút
        
        // Tính thời gian còn lại
        timeRemainingMs = Math.max(0, timeoutMs - elapsed);
        
        // Debug (có thể xóa sau)
        console.log('=== TIMER INFO ===');
        console.log('Reserved at:', new Date(reservedAt));
        console.log('Current time:', new Date(now));
        console.log('Elapsed:', Math.floor(elapsed / 1000), 'seconds');
        console.log('Remaining:', Math.floor(timeRemainingMs / 1000), 'seconds');
        console.log('==================');
    </c:if>
    
    <%-- Booking locked --%>
    <c:if test="${bookingLocked}">
        isBookingLocked = true;
        bookingMessage = "${bookingMessage}";
    </c:if>
        
</script>
</body>
</html>
