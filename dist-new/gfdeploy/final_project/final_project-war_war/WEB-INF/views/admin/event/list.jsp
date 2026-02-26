<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Event Management | Admin</title>

        <!-- Bootstrap 5 -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome 6 -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <!-- Custom CSS -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/event-list.css">
    </head>

    <body>
        <div class="admin-wrap">

            <!-- SIDEBAR -->
            <aside class="sidebar">
                <div class="brand">
                    <div class="logo"><i class="fa-solid fa-masks-theater"></i></div>
                    <div>
                        <div class="title">Theater Admin</div>
                        <small>Event management</small>
                    </div>
                </div>

                <hr style="border-color: var(--line);">

                <div class="px-2">
                    <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:950; letter-spacing:.3px;">
                        Quick actions
                    </div>
                    <div class="mt-2 d-grid gap-2">
                        <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/dashboard" style="border-radius:14px;">
                            <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                        </a>
                        <a class="btn btn-light fw-bold" href="${pageContext.request.contextPath}/admin/events?action=add" style="border-radius:14px;">
                            <i class="fa-solid fa-circle-plus"></i> Add event
                        </a>
                    </div>
                </div>
            </aside>

            <!-- CONTENT -->
            <main class="content">

                <!-- TOPBAR -->
                <div class="topbar">
                    <div class="page-h">
                        <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                            <i class="fa-solid fa-calendar-alt"></i>
                        </div>
                        <div>
                            <h1>Event list</h1>
                            <div class="crumb">Admin / Events / List</div>
                        </div>
                    </div>
                </div>

                <!-- Alerts -->
                <c:if test="${not empty param.success}">
                    <div class="alert alert-success mt-3 mb-0 d-flex align-items-center gap-2">
                        <i class="fa-solid fa-circle-check"></i>
                        <div class="fw-bold">
                            ${param.success}
                        </div>
                    </div>
                </c:if>

                <!-- Stats -->
                <div class="stats-grid">
                    <div class="stat-card upcoming">
                        <div class="stat-icon"><i class="fas fa-clock"></i></div>
                        <div class="stat-info">
                            <h3>${upcomingCount}</h3>
                            <p>Upcoming</p>
                        </div>
                    </div>
                    <div class="stat-card ongoing">
                        <div class="stat-icon"><i class="fas fa-play-circle"></i></div>
                        <div class="stat-info">
                            <h3>${ongoingCount}</h3>
                            <p>Ongoing</p>
                        </div>
                    </div>
                    <div class="stat-card completed">
                        <div class="stat-icon"><i class="fas fa-check-circle"></i></div>
                        <div class="stat-info">
                            <h3>${completedCount}</h3>
                            <p>Completed</p>
                        </div>
                    </div>
                    <div class="stat-card cancelled">
                        <div class="stat-icon"><i class="fas fa-times-circle"></i></div>
                        <div class="stat-info">
                            <h3>${cancelledCount}</h3>
                            <p>Cancelled</p>
                        </div>
                    </div>
                </div>

                <!-- Filter & Search -->
                <div class="filter-section">
                    <form method="get" action="${pageContext.request.contextPath}/admin/events" class="filter-form">
                        <div class="search-box">
                            <i class="fas fa-search"></i>
                            <input type="text" name="keyword" placeholder="Search events..." value="${keyword}" />
                        </div>
                        <select name="status" onchange="this.form.submit()">
                            <option value="">All statuses</option>
                            <option value="Upcoming" ${statusFilter == 'Upcoming' ? 'selected' : ''}>Upcoming</option>
                            <option value="Ongoing" ${statusFilter == 'Ongoing' ? 'selected' : ''}>Ongoing</option>
                            <option value="Completed" ${statusFilter == 'Completed' ? 'selected' : ''}>Completed</option>
                            <option value="Cancelled" ${statusFilter == 'Cancelled' ? 'selected' : ''}>Cancelled</option>
                        </select>
                        <select name="type" onchange="this.form.submit()">
                            <option value="">All types</option>
                            <option value="MeetAndGreet" ${typeFilter == 'MeetAndGreet' ? 'selected' : ''}>Meet &amp; Greet</option>
                            <option value="Workshop" ${typeFilter == 'Workshop' ? 'selected' : ''}>Workshop</option>
                            <option value="FanMeeting" ${typeFilter == 'FanMeeting' ? 'selected' : ''}>Fan Meeting</option>
                            <option value="TalkShow" ${typeFilter == 'TalkShow' ? 'selected' : ''}>Talk Show</option>
                        </select>
                        <button type="submit" class="btn btn-primary fw-bold" style="border-radius:12px;">
                            <i class="fas fa-filter"></i> Filter
                        </button>
                    </form>
                </div>

                <!-- Table -->
                <div class="table-wrap">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead>
                                <tr>
                                    <th style="width:50px;">ID</th>
                                    <th style="min-width:250px;">Event name</th>
                                    <th style="width:120px;">Type</th>
                                    <th style="min-width:150px;">Date &amp; time</th>
                                    <th style="min-width:180px;">Venue</th>
                                    <th style="width:100px;">Attendees</th>
                                    <th style="width:120px;">Ticket price</th>
                                    <th style="width:130px; text-align:center;">Status</th>
                                    <th style="width:120px; text-align:center;">Visibility</th>
                                    <th style="width:200px;">Actions</th>
                                </tr>
                            </thead>

                            <tbody>
                                <c:forEach var="event" items="${events}">
                                    <tr>
                                        <td><strong>${event.eventID}</strong></td>

                                        <!-- Event name -->
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <div class="event-thumbnail">
                                                    <c:choose>
                                                        <c:when test="${not empty event.thumbnailUrl}">
                                                            <img src="${pageContext.request.contextPath}/${event.thumbnailUrl}" alt="${event.eventName}" />
                                                        </c:when>
                                                        <c:otherwise>
                                                            <i class="fas fa-image text-muted"></i>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div>
                                                    <div class="fw-bold text-dark">${event.eventName}</div>
                                                    <small class="text-secondary">${event.artistNames}</small>
                                                </div>
                                            </div>
                                        </td>

                                        <!-- Type -->
                                        <td>
                                            <span class="badge-type">
                                                <c:choose>
                                                    <c:when test="${event.eventType == 'MeetAndGreet'}">Meet &amp; Greet</c:when>
                                                    <c:when test="${event.eventType == 'Workshop'}">Workshop</c:when>
                                                    <c:when test="${event.eventType == 'FanMeeting'}">Fan Meeting</c:when>
                                                    <c:when test="${event.eventType == 'TalkShow'}">Talk Show</c:when>
                                                    <c:otherwise>${event.eventType}</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </td>

                                        <!-- Date -->
                                        <td class="mini">
                                            <fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy HH:mm" />
                                        </td>

                                        <!-- Venue -->
                                        <td>${event.venue}</td>

                                        <!-- Attendees -->
                                        <td>
                                            <div class="limit">
                                                <span class="text-danger fw-bold">${event.currentAttendees}</span>
                                                <span>/</span>
                                                <span class="inf">${event.maxAttendees}</span>
                                            </div>
                                        </td>

                                        <!-- Ticket price -->
                                        <td>
                                            <c:choose>
                                                <c:when test="${event.price == 0}">
                                                    <span class="fw-bold text-success">Free</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="fw-bold text-dark">
                                                        <fmt:formatNumber value="${event.price}" pattern="#,###"/>đ
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Status -->
                                        <td style="text-align:center;">
                                            <span class="status-pill status-${fn:toLowerCase(event.status)}">
                                                <c:choose>
                                                    <c:when test="${event.status == 'Upcoming'}">
                                                        <i class="fa-solid fa-clock"></i> Upcoming
                                                    </c:when>
                                                    <c:when test="${event.status == 'Ongoing'}">
                                                        <i class="fa-solid fa-circle-play"></i> Ongoing
                                                    </c:when>
                                                    <c:when test="${event.status == 'Completed'}">
                                                        <i class="fa-solid fa-check-circle"></i> Completed
                                                    </c:when>
                                                    <c:when test="${event.status == 'Cancelled'}">
                                                        <i class="fa-solid fa-circle-stop"></i> Cancelled
                                                    </c:when>
                                                    <c:otherwise>${event.status}</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </td>

                                        <!-- Visibility -->
                                        <td style="text-align:center;">
                                            <c:choose>
                                                <c:when test="${event.isPublished}">
                                                    <span class="status-pill status-active">
                                                        <i class="fas fa-eye"></i> Published
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-pill status-inactive">
                                                        <i class="fas fa-eye-slash"></i> Draft
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>

                                        <!-- Actions -->
                                        <td class="text-nowrap">
                                            <!-- View registrations -->
                                            <a class="btn btn-success btn-icon" title="View registrations"
                                               href="${pageContext.request.contextPath}/admin/events?action=registrations&id=${event.eventID}">
                                                <i class="fa-solid fa-chart-bar"></i>
                                            </a>

                                            <!-- Edit -->
                                            <a class="btn btn-primary btn-icon" title="Edit"
                                               href="${pageContext.request.contextPath}/admin/events?action=edit&id=${event.eventID}">
                                                <i class="fa-solid fa-pen-to-square"></i>
                                            </a>

                                            <!-- Delete -->
                                            <button type="button"
                                                    class="btn btn-danger btn-icon"
                                                    title="Delete"
                                                    onclick="openDeleteEventModal('${pageContext.request.contextPath}/admin/events?action=delete&id=${event.eventID}', '${event.eventName}')">
                                                <i class="fa-solid fa-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>

                                <c:if test="${empty events}">
                                    <tr>
                                        <td colspan="10" class="empty">
                                            <i class="fa-regular fa-folder-open fa-2x"></i>
                                            <div class="mt-2 fw-bold">No events yet. Add a new one!</div>
                                        </td>
                                    </tr>
                                </c:if>

                            </tbody>
                        </table>
                    </div>
                </div>

            </main>
        </div>

        <!-- ===== DELETE MODAL ===== -->
        <div class="modal fade" id="deleteEventModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header theme">
                        <h5 class="modal-title fw-bold">
                            <i class="fa-solid fa-triangle-exclamation text-warning"></i> Confirm delete
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body text-dark">
                        <div class="d-flex align-items-start gap-3">
                            <div style="width:46px;height:46px;border-radius:16px;display:grid;place-items:center;background:rgba(239,68,68,.12);">
                                <i class="fa-solid fa-trash-can text-danger fs-4"></i>
                            </div>

                            <div>
                                <div class="fw-bold mb-1">Are you sure you want to delete this event?</div>
                                <div class="text-secondary">
                                    Name: <span id="delEventName" class="fw-bold"></span>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer" style="border:none;">
                        <button type="button" class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal">
                            <i class="fa-solid fa-xmark"></i> Cancel
                        </button>
                        <a href="#" id="deleteEventConfirmBtn" class="btn btn-danger fw-bold">
                            <i class="fa-solid fa-trash"></i> Delete
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <!-- Custom JS -->
        <script>
            window.APP_CONTEXT_PATH = '${pageContext.request.contextPath}';
        </script>
        <script src="${pageContext.request.contextPath}/js/admin/event-list.js"></script>

    </body>
</html>
