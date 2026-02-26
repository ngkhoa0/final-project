<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<fmt:setLocale value="${locale}" scope="session" />
<fmt:setBundle basename="i18n.messages" />

<!DOCTYPE html>
<html lang="${locale}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${event.eventName} | BookingStage</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/event-detail.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <!-- Back Button -->
    <div class="back-nav">
        <div class="container">
            <a href="${pageContext.request.contextPath}/events" class="btn-back">
                <i class="fas fa-arrow-left"></i> <fmt:message key="eventDetail.backToList"/>
            </a>
        </div>
    </div>

    <!-- Event Hero Banner -->
    <section class="event-hero">
        <div class="hero-banner">
            <c:choose>
                <c:when test="${not empty event.bannerUrl}">
                    <img src="${event.bannerUrl}" alt="${event.eventName}" class="banner-image" />
                </c:when>
                <c:when test="${not empty event.thumbnailUrl}">
                    <img src="${event.thumbnailUrl}" alt="${event.eventName}" class="banner-image" />
                </c:when>
                <c:otherwise>
                    <div class="banner-placeholder">
                        <i class="fas fa-calendar-star"></i>
                    </div>
                </c:otherwise>
            </c:choose>
            <div class="hero-overlay"></div>
        </div>
    </section>

    <!-- Event Main Content -->
    <section class="event-main">
        <div class="container">
            <div class="event-layout">
                <!-- Left Content -->
                <div class="event-content-left">
                    <div class="event-header">
                        <div class="event-type-badge">
                            <c:choose>
                                <c:when test="${event.eventType == 'MeetAndGreet'}">
                                    <i class="fas fa-handshake"></i> <fmt:message key="eventDetail.type.meetAndGreet"/>
                                </c:when>
                                <c:when test="${event.eventType == 'Workshop'}">
                                    <i class="fas fa-chalkboard-teacher"></i> <fmt:message key="eventDetail.type.workshop"/>
                                </c:when>
                                <c:when test="${event.eventType == 'FanMeeting'}">
                                    <i class="fas fa-users"></i> <fmt:message key="eventDetail.type.fanMeeting"/>
                                </c:when>
                                <c:when test="${event.eventType == 'TalkShow'}">
                                    <i class="fas fa-microphone"></i> <fmt:message key="eventDetail.type.talkShow"/>
                                </c:when>
                            </c:choose>
                        </div>

                        <h1 class="event-name">${event.eventName}</h1>

                        <div class="event-status-tag">
                            <c:choose>
                                <c:when test="${event.status == 'Upcoming'}">
                                    <span class="status-upcoming">
                                        <i class="fas fa-clock"></i> <fmt:message key="eventDetail.status.upcoming"/>
                                    </span>
                                </c:when>
                                <c:when test="${event.status == 'Ongoing'}">
                                    <span class="status-ongoing">
                                        <i class="fas fa-play-circle"></i> <fmt:message key="eventDetail.status.ongoing"/>
                                    </span>
                                </c:when>
                                <c:when test="${event.status == 'Completed'}">
                                    <span class="status-completed">
                                        <i class="fas fa-check-circle"></i> <fmt:message key="eventDetail.status.completed"/>
                                    </span>
                                </c:when>
                            </c:choose>
                        </div>
                    </div>

                    <!-- Event Description -->
                    <div class="event-section">
                        <h2><i class="fas fa-align-left"></i> <fmt:message key="eventDetail.section.intro"/></h2>
                        <div class="event-description">
                            <c:choose>
                                <c:when test="${not empty event.description}">
                                    ${event.description}
                                </c:when>
                                <c:otherwise>
                                    <p><fmt:message key="eventDetail.desc.empty"/></p>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>

                    <!-- Event Details -->
                    <div class="event-section">
                        <h2><i class="fas fa-info-circle"></i> <fmt:message key="eventDetail.section.details"/></h2>
                        <div class="event-details-grid">
                            <div class="detail-item">
                                <div class="detail-icon">
                                    <i class="fas fa-calendar-alt"></i>
                                </div>
                                <div class="detail-content">
                                    <span class="detail-label"><fmt:message key="eventDetail.detail.date"/></span>
                                    <span class="detail-value">
                                        <fmt:formatDate value="${event.eventDate}" pattern="EEEE, dd/MM/yyyy" />
                                    </span>
                                </div>
                            </div>

                            <div class="detail-item">
                                <div class="detail-icon">
                                    <i class="fas fa-clock"></i>
                                </div>
                                <div class="detail-content">
                                    <span class="detail-label"><fmt:message key="eventDetail.detail.time"/></span>
                                    <span class="detail-value">
                                        <fmt:formatDate value="${event.eventDate}" pattern="HH:mm" />
                                        <c:if test="${not empty event.endDate}">
                                            - <fmt:formatDate value="${event.endDate}" pattern="HH:mm" />
                                        </c:if>
                                    </span>
                                </div>
                            </div>

                            <div class="detail-item">
                                <div class="detail-icon">
                                    <i class="fas fa-map-marker-alt"></i>
                                </div>
                                <div class="detail-content">
                                    <span class="detail-label"><fmt:message key="eventDetail.detail.venue"/></span>
                                    <span class="detail-value">${event.venue}</span>
                                    <c:if test="${not empty event.address}">
                                        <span class="detail-subtext">${event.address}</span>
                                    </c:if>
                                </div>
                            </div>

                            <div class="detail-item">
                                <div class="detail-icon">
                                    <i class="fas fa-user-tie"></i>
                                </div>
                                <div class="detail-content">
                                    <span class="detail-label"><fmt:message key="eventDetail.detail.artists"/></span>
                                    <span class="detail-value">${event.artistNames}</span>
                                </div>
                            </div>

                            <c:if test="${not empty event.hostedBy}">
                                <div class="detail-item">
                                    <div class="detail-icon">
                                        <i class="fas fa-building"></i>
                                    </div>
                                    <div class="detail-content">
                                        <span class="detail-label"><fmt:message key="eventDetail.detail.hostedBy"/></span>
                                        <span class="detail-value">${event.hostedBy}</span>
                                    </div>
                                </div>
                            </c:if>

                            <c:if test="${not empty event.contactInfo}">
                                <div class="detail-item">
                                    <div class="detail-icon">
                                        <i class="fas fa-phone"></i>
                                    </div>
                                    <div class="detail-content">
                                        <span class="detail-label"><fmt:message key="eventDetail.detail.contact"/></span>
                                        <span class="detail-value">${event.contactInfo}</span>
                                    </div>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <!-- Requirements -->
                    <c:if test="${not empty event.requirements}">
                        <div class="event-section">
                            <h2><i class="fas fa-clipboard-list"></i> <fmt:message key="eventDetail.section.requirements"/></h2>
                            <div class="requirements-box">
                                <p>${event.requirements}</p>
                            </div>
                        </div>
                    </c:if>
                </div>

                <!-- Right Sidebar -->
                <div class="event-sidebar">
                    <div class="booking-card">
                        <div class="booking-header">
                            <div class="price-display">
                                <c:choose>
                                    <c:when test="${event.price == 0}">
                                        <span class="price-free">
                                            <i class="fas fa-gift"></i> <fmt:message key="eventDetail.price.free"/>
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="price-label"><fmt:message key="eventDetail.price.label"/></span>
                                        <span class="price-amount">
                                            <fmt:formatNumber value="${event.price}" type="number" />đ
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>

                        <div class="booking-info">
                            <div class="info-row">
                                <span class="info-label">
                                    <i class="fas fa-users"></i> <fmt:message key="eventDetail.slots.label"/>
                                </span>
                                <span class="info-value">
                                    ${event.availableSlots}/${event.maxAttendees}
                                </span>
                            </div>
                            <div class="progress-bar">
                                <div class="progress-fill"
                                     style="width: ${(event.currentAttendees * 100.0) / event.maxAttendees}%">
                                </div>
                            </div>

                            <c:if test="${not empty event.registrationDeadline}">
                                <div class="info-row">
                                    <span class="info-label">
                                        <i class="fas fa-hourglass-end"></i> <fmt:message key="eventDetail.deadline.label"/>
                                    </span>
                                    <span class="info-value">
                                        <fmt:formatDate value="${event.registrationDeadline}"
                                                        pattern="dd/MM/yyyy HH:mm" />
                                    </span>
                                </div>
                            </c:if>
                        </div>

                        <div class="booking-actions">
                            <c:choose>
                                <c:when test="${event.isFull()}">
                                    <button class="btn-register disabled" disabled>
                                        <i class="fas fa-times-circle"></i> <fmt:message key="eventDetail.btn.full"/>
                                    </button>
                                </c:when>
                                <c:when test="${!event.canRegister()}">
                                    <button class="btn-register disabled" disabled>
                                        <i class="fas fa-ban"></i> <fmt:message key="eventDetail.btn.cannotRegister"/>
                                    </button>
                                </c:when>
                                <c:otherwise>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.user}">
                                            <button class="btn-register" onclick="registerEvent(${event.eventID})">
                                                <i class="fas fa-ticket-alt"></i> <fmt:message key="eventDetail.btn.register"/>
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="javascript:void(0)" onclick="registerEvent(5)"
                                               class="btn-register">
                                                <i class="fas fa-sign-in-alt"></i> <fmt:message key="eventDetail.btn.loginToRegister"/>
                                            </a>
                                        </c:otherwise>
                                    </c:choose>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="booking-note">
                            <i class="fas fa-info-circle"></i>
                            <small><fmt:message key="eventDetail.note.readBeforeRegister"/></small>
                        </div>
                    </div>
                    </div>
                    <!-- Share Section -->
                    <div class="share-card">
                        <h3><i class="fas fa-share-alt"></i> <fmt:message key="eventDetail.share.title"/></h3>
                        <div class="share-buttons">
                            <button class="share-btn facebook" onclick="shareOnFacebook()">
                                <i class="fab fa-facebook-f"></i> <fmt:message key="eventDetail.share.facebook"/>
                            </button>
                            <button class="share-btn twitter" onclick="shareOnTwitter()">
                                <i class="fab fa-twitter"></i> <fmt:message key="eventDetail.share.twitter"/>
                            </button>
                            <button class="share-btn copy" onclick="copyLink()">
                                <i class="fas fa-link"></i> <fmt:message key="eventDetail.share.copy"/>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Related Events -->
    <c:if test="${not empty relatedEvents}">
        <section class="related-events">
            <div class="container">
                <div class="section-header">
                    <h2><i class="fas fa-calendar-check"></i> <fmt:message key="eventDetail.related.title"/></h2>
                    <p><fmt:message key="eventDetail.related.subtitle"/></p>
                </div>
                <div class="related-grid">
                    <c:forEach var="related" items="${relatedEvents}">
                        <div class="related-card">
                            <div class="related-image">
                                <c:choose>
                                    <c:when test="${not empty related.thumbnailUrl}">
                                        <img src="${related.thumbnailUrl}" alt="${related.eventName}" />
                                    </c:when>
                                    <c:otherwise>
                                        <div class="image-placeholder">
                                            <i class="fas fa-image"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="related-content">
                                <h4>${related.eventName}</h4>
                                <p class="related-date">
                                    <i class="fas fa-calendar"></i>
                                    <fmt:formatDate value="${related.eventDate}" pattern="dd/MM/yyyy HH:mm" />
                                </p>
                                <p class="related-venue">
                                    <i class="fas fa-map-marker-alt"></i>
                                    ${related.venue}
                                </p>
                                <a href="${pageContext.request.contextPath}/event-detail?id=${related.eventID}"
                                   class="btn-related">
                                    <fmt:message key="eventDetail.related.viewDetail"/> <i class="fas fa-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </section>
    </c:if>

    <!-- ✅ Inject i18n for event-detail.js -->
    <script>
      window.I18N_EVENT_DETAIL = {
        eventDetail: {
          register: {
            loginRequired: '<fmt:message key="eventDetail.register.loginRequired"/>',
            confirm: '<fmt:message key="eventDetail.register.confirm"/>',
            errLogin: '<fmt:message key="eventDetail.register.errLogin"/>',
            errGeneric: '<fmt:message key="eventDetail.register.errGeneric"/>'
          },
          share: {
            copied: '<fmt:message key="eventDetail.share.copied"/>',
            copyFail: '<fmt:message key="eventDetail.share.copyFail"/>'
          },
          loading: {
            processing: '<fmt:message key="eventDetail.loading.processing"/>'
          },
          map: {
            viewOnMap: '<fmt:message key="eventDetail.map.viewOnMap"/>'
          }
        }
      };
    </script>
    <script src="${pageContext.request.contextPath}/js/event-detail.js"></script>
</body>
</html>
