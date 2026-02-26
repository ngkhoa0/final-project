<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Details - ${event.eventName}</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* --- 1. RESET & GLOBAL VARIABLES --- */
        :root {
            --primary-color: #4361ee;       /* Modern primary blue */
            --secondary-color: #3f37c9;
            --success-color: #10b981;       /* Soft green */
            --warning-color: #f59e0b;
            --danger-color: #ef4444;
            --dark-sidebar: #0f172a;        /* Dark sidebar */
            --light-bg: #f1f5f9;            /* Light gray background */
            --card-bg: #ffffff;
            --text-main: #1e293b;
            --text-light: #64748b;
            --border-color: #e2e8f0;
            --sidebar-width: 260px;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', sans-serif; }
        body { background-color: var(--light-bg); color: var(--text-main); height: 100vh; overflow: hidden; }
        a { text-decoration: none; color: inherit; }

        /* --- 2. LAYOUT STRUCTURE (SIDEBAR + MAIN) --- */
        .admin-wrapper {
            display: flex;
            height: 100%;
            width: 100%;
        }

        /* Sidebar Styling */
        .sidebar {
            width: var(--sidebar-width);
            background-color: var(--dark-sidebar);
            color: white;
            display: flex;
            flex-direction: column;
            padding: 20px;
            flex-shrink: 0;
        }
        .brand {
            font-size: 20px; font-weight: 700; margin-bottom: 30px;
            display: flex; align-items: center; gap: 10px; color: white;
        }
        .brand i { color: var(--primary-color); }
        .menu-item {
            padding: 12px 15px; border-radius: 8px; color: #94a3b8;
            margin-bottom: 5px; transition: 0.3s; display: flex; align-items: center; gap: 12px; font-weight: 500;
        }
        .menu-item:hover, .menu-item.active {
            background: rgba(255,255,255,0.1); color: white;
        }

        /* Main Content Styling */
        .main-content {
            flex: 1;
            overflow-y: auto; /* Scroll main content */
            padding: 30px;
        }

        /* --- 3. PAGE HEADER & BUTTONS --- */
        .page-header {
            display: flex; align-items: center; justify-content: space-between;
            margin-bottom: 30px;
        }
        .header-left { display: flex; align-items: center; gap: 15px; }
        .btn-back {
            width: 40px; height: 40px; border-radius: 50%;
            background: white; border: 1px solid var(--border-color);
            display: flex; align-items: center; justify-content: center;
            color: var(--text-main); transition: all 0.2s;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        .btn-back:hover { background: var(--primary-color); color: white; border-color: var(--primary-color); }
        h1 { font-size: 24px; font-weight: 700; color: var(--text-main); display: flex; align-items: center; gap: 10px; }

        /* --- 4. CARDS & SECTIONS --- */
        .registration-header, .info-section, .stats-cards {
            margin-bottom: 25px;
        }

        /* Event Summary Card */
        .registration-header {
            background: var(--card-bg); padding: 25px; border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
            border: 1px solid var(--border-color);
        }
        .event-summary { display: flex; gap: 25px; align-items: center; }
        .event-thumbnail {
            width: 120px; height: 120px; border-radius: 10px; overflow: hidden; flex-shrink: 0;
            background: #e2e8f0; border: 1px solid var(--border-color);
        }
        .event-thumbnail img { width: 100%; height: 100%; object-fit: cover; }
        .no-image { width: 100%; height: 100%; display: flex; align-items: center; justify-content: center; color: var(--text-light); font-size: 12px; }

        /* Stats Grid */
        .stats-cards {
            display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px;
        }
        .stat-card-detail {
            background: var(--card-bg); padding: 20px; border-radius: 12px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.03); border: 1px solid var(--border-color);
            display: flex; flex-direction: column; align-items: center; text-align: center;
            position: relative; overflow: hidden;
        }
        /* Top border strips for cards */
        .card-registered { border-top: 4px solid var(--success-color); }
        .card-available { border-top: 4px solid var(--primary-color); }
        .card-percentage { border-top: 4px solid var(--warning-color); }
        .card-price { border-top: 4px solid var(--danger-color); }

        .stat-card-detail i { font-size: 24px; margin-bottom: 10px; opacity: 0.9; }
        .card-registered i { color: var(--success-color); }
        .card-available i { color: var(--primary-color); }
        .card-percentage i { color: var(--warning-color); }
        .card-price i { color: var(--danger-color); }

        .stat-card-detail h3 { font-size: 24px; font-weight: 700; margin: 5px 0; color: var(--text-main); }
        .stat-card-detail p { font-size: 13px; color: var(--text-light); font-weight: 500; }

        /* --- 5. ALERTS & PROGRESS --- */
        .alert-warning {
            background: #fffbeb; border: 1px solid #fcd34d; color: #b45309;
            padding: 15px; border-radius: 8px; display: flex; align-items: center; gap: 10px; margin-bottom: 20px; font-size: 14px;
        }
        .alert-danger {
            background: #fef2f2; border: 1px solid #fecaca; color: #b91c1c;
            padding: 15px; border-radius: 8px; display: flex; align-items: center; gap: 10px; margin-bottom: 20px; font-size: 14px;
        }

        .info-section {
            background: var(--card-bg); padding: 25px; border-radius: 12px;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05); border: 1px solid var(--border-color);
        }
        .info-section h3 {
            font-size: 16px; font-weight: 600; margin-bottom: 20px;
            display: flex; align-items: center; gap: 8px; color: var(--text-main);
        }

        .progress-bar-wrapper {
            height: 20px; background: #e2e8f0; border-radius: 10px; overflow: hidden; margin: 15px 0;
        }
        .progress-bar-fill {
            height: 100%; background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            display: flex; align-items: center; justify-content: center;
            color: white; font-size: 11px; font-weight: 600; transition: width 0.6s ease;
        }

        /* --- 6. TABLE STYLING --- */
        .export-btn {
            background: var(--success-color); color: white; border: none; padding: 8px 16px;
            border-radius: 6px; font-weight: 500; cursor: pointer; display: flex; align-items: center; gap: 8px;
            font-size: 13px; transition: 0.2s; margin-left: auto; /* Push to right */
            margin-bottom: 0; /* Override old css */
        }
        .export-btn:hover { background: #059669; transform: translateY(-1px); }

        .table-container { overflow-x: auto; border-radius: 8px; border: 1px solid var(--border-color); }
        .registrations-table { width: 100%; border-collapse: collapse; }

        .registrations-table thead { background: #f8fafc; color: var(--text-main); border-bottom: 1px solid var(--border-color); }
        .registrations-table th {
            padding: 15px; text-align: left; font-weight: 600; font-size: 13px; color: var(--text-light); text-transform: uppercase; letter-spacing: 0.5px;
        }
        .registrations-table td { padding: 15px; border-bottom: 1px solid var(--border-color); font-size: 14px; color: var(--text-main); }
        .registrations-table tbody tr:hover { background-color: #f8fafc; }
        .registrations-table tbody tr:last-child td { border-bottom: none; }

        .badge-status { padding: 4px 10px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .badge-confirmed { background: #dcfce7; color: #166534; }

        .no-data { text-align: center; padding: 40px; color: var(--text-light); }
        .no-data i { font-size: 40px; margin-bottom: 15px; color: #cbd5e1; }

        /* Responsive */
        @media (max-width: 1024px) {
            .stats-cards { grid-template-columns: repeat(2, 1fr); }
        }
    </style>
</head>
<body>

    <div class="admin-wrapper">

        <div class="sidebar">
            <div class="brand">
                <i class="fas fa-bolt"></i> Admin Manager
            </div>
            <div class="menu">
                <a href="${pageContext.request.contextPath}/admin/events" class="menu-item active">
                    <i class="fas fa-calendar-alt"></i> Event Management
                </a>
            </div>
        </div>

        <div class="main-content">

            <div class="admin-container">
                <div class="page-header">
                    <div class="header-left">
                        <a href="${pageContext.request.contextPath}/admin/events" class="btn-back">
                            <i class="fas fa-arrow-left"></i>
                        </a>
                        <h1>Registration Details</h1>
                    </div>
                </div>

                <div class="registration-header">
                    <div class="event-summary">
                        <div class="event-thumbnail">
                            <c:choose>
                                <c:when test="${not empty event.thumbnailUrl}">
                                    <img src="${pageContext.request.contextPath}/${event.thumbnailUrl}"
                                         alt="${event.eventName}">
                                </c:when>
                                <c:otherwise>
                                    <div class="no-image">
                                        <span>No image</span>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="event-details" style="flex: 1;">
                            <h2 style="font-size: 22px; margin-bottom: 5px; color: #1e293b;">${event.eventName}</h2>
                            <p style="color: #64748b; font-size: 14px;">Manage the list of attendees for this event.</p>
                        </div>
                    </div>
                </div>

                <div class="stats-cards">
                    <div class="stat-card-detail card-registered">
                        <i class="fas fa-user-check"></i>
                        <h3>${event.currentAttendees}</h3>
                        <p>Registered attendees</p>
                    </div>
                    <div class="stat-card-detail card-available">
                        <i class="fas fa-users"></i>
                        <h3>${event.availableSlots}</h3>
                        <p>Available slots</p>
                    </div>
                    <div class="stat-card-detail card-percentage">
                        <i class="fas fa-percentage"></i>
                        <h3>
                            <fmt:formatNumber value="${(event.currentAttendees * 100.0) / event.maxAttendees}"
                                              maxFractionDigits="1" />%
                        </h3>
                        <p>Fill rate</p>
                    </div>
                    <div class="stat-card-detail card-price">
                        <i class="fas fa-ticket-alt"></i>
                        <h3>
                            <c:choose>
                                <c:when test="${event.price == 0}">
                                    Free
                                </c:when>
                                <c:otherwise>
                                    <fmt:formatNumber value="${event.price}" type="number" /> VND
                                </c:otherwise>
                            </c:choose>
                        </h3>
                        <p>Ticket price</p>
                    </div>
                </div>

                <c:if test="${event.currentAttendees >= event.maxAttendees * 0.9 && !event.isFull()}">
                    <div class="alert-warning">
                        <i class="fas fa-exclamation-triangle"></i>
                        <span><strong>Warning:</strong> The event is almost full! Only ${event.availableSlots} slots left.</span>
                    </div>
                </c:if>

                <c:if test="${event.isFull()}">
                    <div class="alert-danger">
                        <i class="fas fa-times-circle"></i>
                        <span><strong>Notice:</strong> The event is full! No more registrations can be added.</span>
                    </div>
                </c:if>

                <div class="info-section">
                    <h3><i class="fas fa-chart-line"></i> Registration progress</h3>
                    <div class="progress-bar-wrapper">
                        <div class="progress-bar-fill"
                             style="width: ${(event.currentAttendees * 100.0) / event.maxAttendees}%">
                            ${event.currentAttendees} / ${event.maxAttendees}
                        </div>
                    </div>
                </div>

                <div class="info-section">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                        <h3><i class="fas fa-users"></i> Registration list (${registrations.size()})</h3>
                        <c:if test="${not empty registrations}">
                            <button class="export-btn" onclick="exportToCSV()">
                                <i class="fas fa-file-excel"></i> Export to Excel
                            </button>
                        </c:if>
                    </div>

                    <c:choose>
                        <c:when test="${not empty registrations}">
                            <div class="table-container">
                                <table class="registrations-table" id="registrationsTable">
                                    <thead>
                                        <tr>
                                            <th>No.</th>
                                            <th>Full name</th>
                                            <th>Email</th>
                                            <th>Phone number</th>
                                            <th>Registration date</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="reg" items="${registrations}" varStatus="status">
                                            <tr>
                                                <td>${status.index + 1}</td>
                                                <td style="font-weight: 500;">${reg.userID.fullName}</td>
                                                <td>${reg.userID.email}</td>
                                                <td>${reg.userID.phone}</td>
                                                <td>
                                                    <fmt:formatDate value="${reg.registrationDate}"
                                                                    pattern="dd/MM/yyyy HH:mm" />
                                                </td>
                                                <td>
                                                    <span class="badge-status badge-confirmed">${reg.status}</span>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="no-data">
                                <i class="fas fa-inbox"></i>
                                <h3>No registrations yet</h3>
                                <p>No one has registered for this event yet.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Export to CSV (Keep original logic)
        function exportToCSV() {
            const table = document.getElementById('registrationsTable');
            let csv = [];

            // Headers
            const headers = [];
            table.querySelectorAll('thead th').forEach(th => {
                headers.push(th.textContent.trim());
            });
            csv.push(headers.join(','));

            // Rows
            table.querySelectorAll('tbody tr').forEach(tr => {
                const row = [];
                tr.querySelectorAll('td').forEach(td => {
                    row.push('"' + td.textContent.trim() + '"');
                });
                csv.push(row.join(','));
            });

            // Download
            const csvContent = '\uFEFF' + csv.join('\n'); // \uFEFF for UTF-8 BOM
            const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' });
            const link = document.createElement('a');
            link.href = URL.createObjectURL(blob);
            link.download = 'registration-list-${event.eventID}.csv';
            link.click();
        }
    </script>
</body>
</html>
