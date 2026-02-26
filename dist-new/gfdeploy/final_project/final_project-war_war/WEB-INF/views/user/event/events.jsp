<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="cookieLang" value="${not empty cookie.lang ? cookie.lang.value : ''}" />
<c:set var="rawLang"
       value="${not empty sessionScope.lang ? sessionScope.lang
                : (not empty sessionScope.locale ? sessionScope.locale
                : (not empty cookieLang ? cookieLang : 'vi'))}" />

<c:set var="normLang" value="${fn:replace(rawLang, '-', '_')}" />
<c:set var="lang2" value="${fn:substring(normLang, 0, 2)}" />

<c:choose>
    <c:when test="${lang2 == 'vi' or lang2 == 'en' or lang2 == 'ja'
                    or lang2 == 'th' or lang2 == 'zh' or lang2 == 'ko'
                    or lang2 == 'hi'}">
        <%-- ok --%>
    </c:when>
    <c:otherwise>
        <c:set var="lang2" value="vi"/>
    </c:otherwise>
</c:choose>

<c:set var="locale" value="${lang2}" scope="session" />
<fmt:setLocale value="${locale}" scope="session"/>
<fmt:setBundle basename="i18n.messages"/>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><fmt:message key="events.pageTitle"/> | BookingStage</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/event.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <a href="${pageContext.request.contextPath}/" class="btn-primary" style="display:inline-flex;align-items:center;gap:8px;margin-bottom:16px;"><i class="fas fa-home"></i> <fmt:message key="events.backHome"/></a>
            <h1 class="hero-title">
                <i class="fas fa-star"></i> <fmt:message key="events.heroTitle"/>
            </h1>
            <p class="hero-subtitle">
                <fmt:message key="events.heroSubtitle"/>
            </p>
            <div class="hero-search">
                <form method="get" action="${pageContext.request.contextPath}/events">
                    <div class="search-box">
                        <i class="fas fa-search"></i>
                        <input type="text" name="keyword" placeholder="<fmt:message key='events.search.placeholder'/>" 
                               value="${keyword}" />
                        <button type="submit" class="search-btn"><fmt:message key="events.search.button"/></button>
                    </div>
                </form>
            </div>
        </div>
    </section>

    <!-- Filter Section -->
    <section class="filter-section">
        <div class="container">
            <div class="filter-tabs">
                <a href="${pageContext.request.contextPath}/events" 
                   class="filter-tab ${empty typeFilter ? 'active' : ''}">
                    <i class="fas fa-th"></i> <fmt:message key="events.filter.all"/>
                </a>
                <a href="${pageContext.request.contextPath}/events?type=MeetAndGreet" 
                   class="filter-tab ${typeFilter == 'MeetAndGreet' ? 'active' : ''}">
                    <i class="fas fa-handshake"></i> <fmt:message key="events.type.meet"/>
                </a>
                <a href="${pageContext.request.contextPath}/events?type=Workshop" 
                   class="filter-tab ${typeFilter == 'Workshop' ? 'active' : ''}">
                    <i class="fas fa-chalkboard-teacher"></i> <fmt:message key="events.type.workshop"/>
                </a>
                <a href="${pageContext.request.contextPath}/events?type=FanMeeting" 
                   class="filter-tab ${typeFilter == 'FanMeeting' ? 'active' : ''}">
                    <i class="fas fa-users"></i> <fmt:message key="events.type.fanmeeting"/>
                </a>
                <a href="${pageContext.request.contextPath}/events?type=TalkShow" 
                   class="filter-tab ${typeFilter == 'TalkShow' ? 'active' : ''}">
                    <i class="fas fa-microphone"></i> <fmt:message key="events.type.talkshow"/>
                </a>
            </div>
        </div>
    </section>

    <!-- Upcoming Events Highlight -->
    <c:if test="${not empty upcomingEvents && empty keyword && empty typeFilter}">
        <section class="upcoming-section">
            <div class="container">
                <div class="section-header">
                    <h2><i class="fas fa-fire"></i> <fmt:message key="events.upcoming.title"/></h2>
                    <p><fmt:message key="events.upcoming.subtitle"/></p>
                </div>
                <div class="upcoming-grid">
                    <c:forEach var="event" items="${upcomingEvents}" varStatus="status">
                        <c:if test="${status.index < 6}">
                            <div class="upcoming-card" data-aos="fade-up" data-aos-delay="${status.index * 100}">
                                <div class="upcoming-image">
                                    <c:choose>
                                        <c:when test="${not empty event.thumbnailUrl}">
                                            <img src="${event.thumbnailUrl}" alt="${event.eventName}" />
                                        </c:when>
                                        <c:otherwise>
                                            <img src="${pageContext.request.contextPath}/assets/images/event-placeholder.jpg" 
                                                 alt="<fmt:message key='events.image.alt'/>" />
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="event-type-badge">
                                        <c:choose>
                                            <c:when test="${event.eventType == 'MeetAndGreet'}"><fmt:message key="events.type.meet"/></c:when>
                                            <c:when test="${event.eventType == 'Workshop'}"><fmt:message key="events.type.workshop"/></c:when>
                                            <c:when test="${event.eventType == 'FanMeeting'}"><fmt:message key="events.type.fanmeeting"/></c:when>
                                            <c:when test="${event.eventType == 'TalkShow'}"><fmt:message key="events.type.talkshow"/></c:when>
                                        </c:choose>
                                    </div>
                                    <c:if test="${event.isFull()}">
                                        <div class="sold-out-badge"><fmt:message key="events.soldout"/></div>
                                    </c:if>
                                </div>
                                <div class="upcoming-content">
                                    <h3>${event.eventName}</h3>
                                    <div class="event-meta">
                                        <div class="meta-item">
                                            <i class="fas fa-calendar"></i>
                                            <fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy" />
                                        </div>
                                        <div class="meta-item">
                                            <i class="fas fa-clock"></i>
                                            <fmt:formatDate value="${event.eventDate}" pattern="HH:mm" />
                                        </div>
                                        <div class="meta-item">
                                            <i class="fas fa-map-marker-alt"></i>
                                            ${event.venue}
                                        </div>
                                    </div>
                                    <div class="event-artists">
                                        <i class="fas fa-user-tie"></i> ${event.artistNames}
                                    </div>
                                    <div class="event-footer">
                                        <div class="event-price">
                                            <c:choose>
                                                <c:when test="${event.price == 0}">
                                                    <span class="price-free"><fmt:message key="events.price.free"/></span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="price-amount">
                                                        <fmt:formatNumber value="${event.price}" type="number" 
                                                                         groupingUsed="true" />đ
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="event-attendees">
                                            <i class="fas fa-users"></i> 
                                            ${event.currentAttendees}/${event.maxAttendees}
                                        </div>
                                    </div>
                                    <a href="${pageContext.request.contextPath}/event-detail?id=${event.eventID}" 
                                       class="btn-detail">
                                        <fmt:message key="events.viewDetail"/> <i class="fas fa-arrow-right"></i>
                                    </a>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </section>
    </c:if>

    <!-- All Events Section -->
    <section class="events-section">
        <div class="container">
            <div class="section-header">
                <h2>
                    <i class="fas fa-calendar-alt"></i> 
                    <c:choose>
                        <c:when test="${not empty keyword}"><fmt:message key="events.section.searchResult"><fmt:param value="${keyword}"/></fmt:message></c:when>
                        <c:when test="${not empty typeFilter}">
                            <c:choose>
                                <c:when test="${typeFilter == 'MeetAndGreet'}"><fmt:message key="events.section.meetOnly"/></c:when>
                                <c:when test="${typeFilter == 'Workshop'}"><fmt:message key="events.type.workshop"/></c:when>
                                <c:when test="${typeFilter == 'FanMeeting'}"><fmt:message key="events.type.fanmeeting"/></c:when>
                                <c:when test="${typeFilter == 'TalkShow'}"><fmt:message key="events.type.talkshow"/></c:when>
                            </c:choose>
                        </c:when>
                        <c:otherwise><fmt:message key="events.section.all"/></c:otherwise>
                    </c:choose>
                </h2>
                <p>
                    <c:choose>
                        <c:when test="${not empty events}">
                            <fmt:message key="events.section.found"><fmt:param value="${events.size()}"/></fmt:message>
                        </c:when>
                        <c:otherwise>
                            <fmt:message key="events.section.none"/>
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>

            <c:choose>
                <c:when test="${not empty events}">
                    <div class="events-grid">
                        <c:forEach var="event" items="${events}" varStatus="status">
                            <div class="event-card" data-aos="zoom-in" data-aos-delay="${status.index * 50}">
                                <div class="event-image">
                                    <c:choose>
                                        <c:when test="${not empty event.thumbnailUrl}">
                                            <img src="${event.thumbnailUrl}" alt="${event.eventName}" />
                                        </c:when>
                                        <c:otherwise>
                                            <div class="image-placeholder">
                                                <i class="fas fa-image"></i>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="event-status-badge">
                                        <c:choose>
                                            <c:when test="${event.status == 'Upcoming'}">
                                                <span class="badge-upcoming"><fmt:message key="events.badge.upcoming"/></span>
                                            </c:when>
                                            <c:when test="${event.status == 'Ongoing'}">
                                                <span class="badge-ongoing"><fmt:message key="events.badge.ongoing"/></span>
                                            </c:when>
                                        </c:choose>
                                    </div>
                                </div>
                                <div class="event-content">
                                    <span class="event-category">
                                        <c:choose>
                                            <c:when test="${event.eventType == 'MeetAndGreet'}">
                                                <i class="fas fa-handshake"></i> <fmt:message key="events.type.meet"/>
                                            </c:when>
                                            <c:when test="${event.eventType == 'Workshop'}">
                                                <i class="fas fa-chalkboard-teacher"></i> <fmt:message key="events.type.workshop"/>
                                            </c:when>
                                            <c:when test="${event.eventType == 'FanMeeting'}">
                                                <i class="fas fa-users"></i> <fmt:message key="events.type.fanmeeting"/>
                                            </c:when>
                                            <c:when test="${event.eventType == 'TalkShow'}">
                                                <i class="fas fa-microphone"></i> <fmt:message key="events.type.talkshow"/>
                                            </c:when>
                                        </c:choose>
                                    </span>
                                    <h3 class="event-title">${event.eventName}</h3>
                                    <div class="event-info">
                                        <div class="info-item">
                                            <i class="fas fa-calendar-day"></i>
                                            <span><fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy HH:mm" /></span>
                                        </div>
                                        <div class="info-item">
                                            <i class="fas fa-map-marker-alt"></i>
                                            <span>${event.venue}</span>
                                        </div>
                                        <div class="info-item">
                                            <i class="fas fa-user-friends"></i>
                                            <span>${event.artistNames}</span>
                                        </div>
                                    </div>
                                    <div class="event-bottom">
                                        <div class="event-price-tag">
                                            <c:choose>
                                                <c:when test="${event.price == 0}">
                                                    <span class="free-badge"><fmt:message key="events.price.free"/></span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="price-value">
                                                        <fmt:formatNumber value="${event.price}" type="number" />đ
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <a href="${pageContext.request.contextPath}/event-detail?id=${event.eventID}" 
                                           class="btn-view">
                                            <fmt:message key="events.button.detail"/> <i class="fas fa-chevron-right"></i>
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="no-events">
                        <i class="fas fa-calendar-times"></i>
                        <h3><fmt:message key="events.noEvents.title"/></h3>
                        <p><fmt:message key="events.noEvents.desc"/></p>
                        <a href="${pageContext.request.contextPath}/events" class="btn-primary">
                            <i class="fas fa-redo"></i> <fmt:message key="events.noEvents.viewAll"/>
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </section>

    <!-- Popular Events Sidebar (nếu có) -->
    <c:if test="${not empty popularEvents && empty keyword && empty typeFilter}">
        <section class="popular-section">
            <div class="container">
                <div class="section-header">
                    <h2><i class="fas fa-trophy"></i> <fmt:message key="events.popular.title"/></h2>
                    <p><fmt:message key="events.popular.subtitle"/></p>
                </div>
                <div class="popular-grid">
                    <c:forEach var="event" items="${popularEvents}">
                        <div class="popular-card">
                            <div class="popular-image">
                                <c:choose>
                                    <c:when test="${not empty event.thumbnailUrl}">
                                        <img src="${event.thumbnailUrl}" alt="${event.eventName}" />
                                    </c:when>
                                    <c:otherwise>
                                        <div class="image-placeholder-small">
                                            <i class="fas fa-image"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="popular-info">
                                <h4>${event.eventName}</h4>
                                <p><i class="fas fa-calendar"></i> 
                                   <fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy" />
                                </p>
                                <div class="popular-stats">
                                    <span class="stat-item">
                                        <i class="fas fa-users"></i> ${event.currentAttendees} <fmt:message key="events.peopleUnit"/>
                                    </span>
                                    <a href="${pageContext.request.contextPath}/event-detail?id=${event.eventID}" 
                                       class="link-view"><fmt:message key="events.popular.view"/></a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </section>
    </c:if>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/aos/2.3.4/aos.js"></script>
    <script src="${pageContext.request.contextPath}/js/event.js"></script>
</body>
</html>
