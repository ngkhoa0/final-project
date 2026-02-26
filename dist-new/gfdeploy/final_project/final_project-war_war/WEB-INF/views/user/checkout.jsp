<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setLocale value="${locale}" scope="session" />
<fmt:setBundle basename="i18n.messages" />

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><fmt:message key="checkout.pageTitle"/></title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Montserrat:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/checkout.css">
</head>
<body>
<div class="container">
    <div class="section">
        <h2><fmt:message key="checkout.h2.confirmPayment"/></h2>

        <c:if test="${not empty error}">
            <div class="error-message">⚠️ ${error}</div>
        </c:if>

        <div class="user-info">
            <h3><fmt:message key="checkout.h3.customerInfo"/></h3>

            <div class="info-row">
                <div class="info-label"><fmt:message key="checkout.label.fullName"/></div>
                <div class="info-value">${user.fullName}</div>
            </div>
            <div class="info-row">
                <div class="info-label"><fmt:message key="checkout.label.email"/></div>
                <div class="info-value">${user.email}</div>
            </div>
            <div class="info-row">
                <div class="info-label"><fmt:message key="checkout.label.phone"/></div>
                <div class="info-value">
                    <c:choose>
                        <c:when test="${user.phone != null}">
                            ${user.phone}
                        </c:when>
                        <c:otherwise>
                            <fmt:message key="checkout.value.notUpdated"/>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>

        <div class="payment-method">
            <h3><fmt:message key="checkout.h3.paymentMethod"/></h3>

            <form method="post" action="${pageContext.request.contextPath}/checkout" id="checkoutForm">
                <div class="payment-options">
                    <label class="payment-option" data-method="vnpay">
                        <input type="radio" name="paymentMethod" value="VNPAY">
                        <div class="payment-icon">💳</div>
                        <div class="payment-info">
                            <h4><fmt:message key="checkout.method.vnpay.title"/></h4>
                            <p><fmt:message key="checkout.method.vnpay.desc"/></p>
                        </div>
                    </label>

                    <label class="payment-option" data-method="momo">
                        <input type="radio" name="paymentMethod" value="MOMO">
                        <div class="payment-icon">📱</div>
                        <div class="payment-info">
                            <h4><fmt:message key="checkout.method.momo.title"/></h4>
                            <p><fmt:message key="checkout.method.momo.desc"/></p>
                        </div>
                    </label>

                    <label class="payment-option" data-method="banking">
                        <input type="radio" name="paymentMethod" value="BANKING">
                        <div class="payment-icon">🏦</div>
                        <div class="payment-info">
                            <h4><fmt:message key="checkout.method.banking.title"/></h4>
                            <p><fmt:message key="checkout.method.banking.desc"/></p>
                        </div>
                    </label>
                </div>

                <!-- ✨ VNPAY DETAILS -->
                <div class="payment-details" id="vnpay-details">
                    <h4 style="color: #DFBD69; margin-bottom: 15px; font-size: 16px;">
                        <fmt:message key="checkout.vnpay.chooseBank"/>
                    </h4>

                    <div class="bank-grid">
                        <div class="bank-item" data-bank="VCB">
                            <img src="https://api.vietqr.io/img/VCB.png" alt="Vietcombank">
                            <span>Vietcombank</span>
                        </div>
                        <div class="bank-item" data-bank="TCB">
                            <img src="https://api.vietqr.io/img/TCB.png" alt="Techcombank">
                            <span>Techcombank</span>
                        </div>
                        <div class="bank-item" data-bank="MB">
                            <img src="https://api.vietqr.io/img/MB.png" alt="MBBank">
                            <span>MBBank</span>
                        </div>
                        <div class="bank-item" data-bank="VIB">
                            <img src="https://api.vietqr.io/img/VIB.png" alt="VIB">
                            <span>VIB</span>
                        </div>
                        <div class="bank-item" data-bank="ACB">
                            <img src="https://api.vietqr.io/img/ACB.png" alt="ACB">
                            <span>ACB</span>
                        </div>
                        <div class="bank-item" data-bank="TPB">
                            <img src="https://api.vietqr.io/img/TPB.png" alt="TPBank">
                            <span>TPBank</span>
                        </div>
                        <div class="bank-item" data-bank="BIDV">
                            <img src="https://api.vietqr.io/img/BIDV.png" alt="BIDV">
                            <span>BIDV</span>
                        </div>
                        <div class="bank-item" data-bank="VPB">
                            <img src="https://api.vietqr.io/img/VPB.png" alt="VPBank">
                            <span>VPBank</span>
                        </div>
                    </div>

                    <input type="text" class="demo-input" placeholder="<fmt:message key='checkout.vnpay.placeholder.cardNumber'/>">
                    <input type="text" class="demo-input" placeholder="<fmt:message key='checkout.vnpay.placeholder.cardHolder'/>">
                    <input type="text" class="demo-input" placeholder="<fmt:message key='checkout.vnpay.placeholder.otp'/>">
                    <div class="demo-notice">🚨 <fmt:message key="checkout.demo.anyInfoOk"/></div>
                </div>

                <!-- ✨ MOMO DETAILS -->
                <div class="payment-details" id="momo-details">
                    <div class="qr-display">
                        <h4 style="color: #DFBD69; margin-bottom: 10px;"><fmt:message key="checkout.momo.scanTitle"/></h4>
                        <div class="qr-wrapper" title="<fmt:message key='checkout.qr.clickToSimulate'/>">
                            <img src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=MOMO_DEMO_ORDER" alt="Momo QR">
                        </div>
                        <div class="qr-info">
                            <fmt:message key="checkout.momo.instruction.line1"/><br>
                            <strong><fmt:message key="checkout.momo.instruction.line2Strong"/></strong>
                        </div>
                        <div class="demo-notice"><fmt:message key="checkout.qr.noticeClickToSimulateSuccess"/></div>
                    </div>
                </div>

                <!-- ✨ BANKING DETAILS -->
                <div class="payment-details" id="banking-details">
                    <div class="qr-display">
                        <h4 style="color: #DFBD69; margin-bottom: 10px;"><fmt:message key="checkout.banking.transferTitle"/></h4>
                        <div class="qr-wrapper" title="<fmt:message key='checkout.qr.clickToSimulate'/>">
                            <img src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=BANK_DEMO_ORDER" alt="Banking QR">
                        </div>

                        <div class="qr-info">
                            <fmt:message key="checkout.banking.bankLabel"/>: <strong><fmt:message key="checkout.banking.bankValue"/></strong><br>
                            <fmt:message key="checkout.banking.accNoLabel"/>: <strong><fmt:message key="checkout.banking.accNoValue"/></strong><br>
                            <fmt:message key="checkout.banking.accNameLabel"/>: <strong><fmt:message key="checkout.banking.accNameValue"/></strong><br>
                            <fmt:message key="checkout.banking.contentLabel"/>: <strong><fmt:message key="checkout.banking.contentValue"/></strong>
                        </div>

                        <div class="demo-notice"><fmt:message key="checkout.qr.noticeClickToSimulateSuccess"/></div>
                    </div>
                </div>
            </form>
        </div>

        <div class="promotion-section">
            <h3><fmt:message key="checkout.h3.promoCode"/></h3>
            <select id="promotionSelect" name="promotionId" form="checkoutForm" onchange="calculateDiscount()">
                <option value="0"><fmt:message key="checkout.promo.selectDefault"/></option>

                <c:forEach var="promo" items="${promotions}">
                    <option value="${promo.promotionID}"
                            data-type="${promo.discountType}"
                            data-value="${promo.discountValue}"
                            data-min="${promo.minOrderAmount != null ? promo.minOrderAmount : 0}"
                            data-max="${promo.maxDiscount != null ? promo.maxDiscount : 0}">
                        ${promo.code} - ${promo.name}
                        <c:choose>
                            <c:when test="${promo.discountType == 'PERCENT'}">
                                (<fmt:message key="checkout.promo.discountPrefix"/>
                                <fmt:formatNumber value="${promo.discountValue}" type="number" maxFractionDigits="0"/>%)
                            </c:when>
                            <c:otherwise>
                                (<fmt:message key="checkout.promo.discountPrefix"/>
                                <fmt:formatNumber value="${promo.discountValue}" type="number" maxFractionDigits="0"/>₫)
                            </c:otherwise>
                        </c:choose>
                    </option>
                </c:forEach>
            </select>
            <div id="promotionMessage"></div>
        </div>
    </div>

    <div class="section order-summary">
        <h2><fmt:message key="checkout.h2.yourTickets"/></h2>

        <div class="cart-items">
            <c:forEach var="item" items="${cartItems}">
                <div class="cart-item">
                    <div class="cart-item-header">
                        <span class="seat-number">
                            <fmt:message key="checkout.ticket.seatPrefix"/> ${item.seatNumber}
                        </span>
                        <span class="seat-price">
                            <fmt:formatNumber value="${item.price}" type="number" maxFractionDigits="0"/>
                            <small style="font-size: 0.8em;">₫</small>
                        </span>
                    </div>

                    <div class="seat-info">
                        <span class="seat-type ${item.seatType == 'VIP' ? 'vip' : 'normal'}">
                            <c:choose>
                                <c:when test="${item.seatType == 'VIP'}">
                                    <fmt:message key="checkout.seatType.vip"/>
                                </c:when>
                                <c:otherwise>
                                    <fmt:message key="checkout.seatType.normal"/>
                                </c:otherwise>
                            </c:choose>
                        </span>
                        <span style="font-style: italic;">• ${item.showName}</span>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div class="summary-row">
            <span><fmt:message key="checkout.summary.quantity"/></span>
            <span style="font-weight: 600; color: #fff;">
                ${cartItems.size()} <fmt:message key="checkout.summary.ticketUnit"/>
            </span>
        </div>

        <div class="summary-row">
            <span><fmt:message key="checkout.summary.subtotal"/></span>
            <span id="originalTotal">
                <fmt:formatNumber value="${total}" type="number" maxFractionDigits="0"/>
                <small>₫</small>
            </span>
        </div>

        <div id="discountRow" style="display: none;" class="summary-row discount-row">
            <span><fmt:message key="checkout.summary.discount"/></span>
            <span id="discountValue">- 0 ₫</span>
        </div>

        <div class="summary-row total">
            <span><fmt:message key="checkout.summary.total"/></span>
            <span id="finalTotal">
                <fmt:formatNumber value="${total}" type="number" maxFractionDigits="0"/>
                <small>₫</small>
            </span>
        </div>

        <div style="margin-top: 40px;">
            <button type="submit" form="checkoutForm" class="btn btn-primary">
                <fmt:message key="checkout.btn.confirm"/>
            </button>
            <a href="${pageContext.request.contextPath}/cart" class="btn btn-secondary">
                <fmt:message key="checkout.btn.backToCart"/>
            </a>
        </div>
    </div>
</div>

<!-- ✅ LINK JS EXTERNAL -->
 <script>
  window.I18N_CHECKOUT = {
    qrTitle: "<fmt:message key='checkout.js.qrTitle'/>",
    qrSuccessText: "<fmt:message key='checkout.js.qrSuccessText'/>",
    continuePay: "<fmt:message key='checkout.js.continuePay'/>",
    cancel: "<fmt:message key='checkout.js.cancel'/>",

    minOrderMsg: "<fmt:message key='checkout.js.minOrderMsg'/>",                 // {amount}
    promoAppliedMsg: "<fmt:message key='checkout.js.promoAppliedMsg'/>",         // {amount}
    noticeTitle: "<fmt:message key='checkout.js.noticeTitle'/>",
    choosePaymentMethod: "<fmt:message key='checkout.js.choosePaymentMethod'/>",
    understood: "<fmt:message key='checkout.js.understood'/>",

    missingInfoTitle: "<fmt:message key='checkout.js.missingInfoTitle'/>",
    chooseBankToContinue: "<fmt:message key='checkout.js.chooseBankToContinue'/>",
    ok: "<fmt:message key='checkout.js.ok'/>",

    missingCardInfo: "<fmt:message key='checkout.js.missingCardInfo'/>",
    back: "<fmt:message key='checkout.js.back'/>",

    processing: "<fmt:message key='checkout.js.processing'/>",
    confirmPaymentTitle: "<fmt:message key='checkout.js.confirmPaymentTitle'/>",
    bankLabel: "<fmt:message key='checkout.js.bankLabel'/>",
    cardNoLabel: "<fmt:message key='checkout.js.cardNoLabel'/>",
    totalLabel: "<fmt:message key='checkout.js.totalLabel'/>",

    confirmDebit: "<fmt:message key='checkout.js.confirmDebit'/>",
    complete: "<fmt:message key='checkout.js.complete'/>",

    amountLabel: "<fmt:message key='checkout.js.amountLabel'/>",
    methodLabel: "<fmt:message key='checkout.js.methodLabel'/>",

    // Demo autofill values (có thể giữ nguyên hoặc dịch)
    demoCardNumber: "<fmt:message key='checkout.js.demo.cardNumber'/>",
    demoCardName: "<fmt:message key='checkout.js.demo.cardName'/>",
    demoOtp: "<fmt:message key='checkout.js.demo.otp'/>"
  };
</script>
<script src="${pageContext.request.contextPath}/js/checkout.js"></script>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</body>
</html>
