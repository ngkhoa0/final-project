<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="en_US"/>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detailed Revenue Statistics - Theater Admin</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome 6 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <!-- Custom CSS -->
    <link href="${pageContext.request.contextPath}/assets/css/admin/revenue-list.css" rel="stylesheet">
</head>

<body>
    <div class="admin-wrap">
        <!-- ==================== SIDEBAR ==================== -->
        <aside class="sidebar">
            <div class="brand">
                <div class="logo">
                    <i class="fa-solid fa-masks-theater"></i>
                </div>
                <div>
                    <div class="title">Theater Admin</div>
                    <small>Theater Management</small>
                </div>
            </div>

            <hr style="border-color: var(--border-color); opacity: 0.5;">

            <div class="px-2">
                <div class="text-uppercase mb-3" style="font-size:11px; color:var(--text-muted); font-weight:800; letter-spacing:1px;">
                    QUICK ACTIONS
                </div>
                <div class="d-grid gap-3">
                    <a class="btn btn-glass text-start" href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="fa-solid fa-arrow-left me-2"></i> Back to Dashboard
                    </a>
                    <a href="" class="btn btn-refresh text-start" style="border-radius:12px; padding: 10px 20px;">
                        <i class="fa-solid fa-rotate-right me-2"></i> Refresh data
                    </a>
                </div>
            </div>
        </aside>

        <!-- ==================== MAIN CONTENT ==================== -->
        <main class="content">
            <!-- HEADER -->
            <div class="topbar">
                <div class="page-h">
                    <h1>📊 Detailed Revenue Statistics</h1>
                    <div class="crumb">
                        <i class="fa-solid fa-house-chimney"></i>
                        Admin / Statistics / Revenue Analysis
                    </div>
                </div>
               <div class="d-none d-md-block update-time">
    <i class="fa-regular fa-clock me-1"></i> 
    Updated: <fmt:formatDate value="<%= new java.util.Date() %>" pattern="dd/MM/yyyy HH:mm"/>
</div>
            </div>

            <%-- ==================== DETAILED CALCULATIONS ==================== --%>
            <c:set var="userRefund" value="${totalRefund - showCancelledRefund}" />
            <c:set var="cancellationFee" value="${totalCancellationFee != null ? totalCancellationFee : 0}" />
            <c:set var="totalCollected" value="${totalRevenue + userRefund + showCancelledRefund}" />
            <c:set var="netProfit" value="${totalRevenue + cancellationFee - totalDiscount}" />

            <%-- ==================== MAIN STATS CARDS ==================== --%>
            <div class="row g-4 mb-4">
                <!-- 💰 TOTAL COLLECTED -->
                <div class="col-md-4">
                    <div class="stat-card-box bg-gradient-info position-relative overflow-hidden">
                        <i class="fa-solid fa-money-bill-trend-up stat-icon"></i>
                        <div>
                            <div class="card-title-sm">💰 Total Collected</div>
                            <div class="card-value">
                                <fmt:formatNumber value="${totalCollected}" pattern="#,###"/> ₫
                            </div>
                            <small style="opacity: 0.8; font-size: 0.75rem;">
                                All paid orders (PAID status)
                            </small>
                        </div>
                    </div>
                </div>

                <!-- ✅ ACTUAL REVENUE -->
                <div class="col-md-4">
                    <div class="stat-card-box bg-gradient-success position-relative overflow-hidden">
                        <i class="fa-solid fa-sack-dollar stat-icon"></i>
                        <div>
                            <div class="card-title-sm">✅ Actual Revenue</div>
                            <div class="card-value">
                                <fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> ₫
                            </div>
                            <small style="opacity: 0.8; font-size: 0.75rem;">
                                After user refunds + show cancellation refunds
                            </small>
                        </div>
                    </div>
                </div>

                <!-- 📈 NET PROFIT -->
                <div class="col-md-4">
                    <div class="stat-card-box bg-gradient-purple position-relative overflow-hidden">
                        <i class="fa-solid fa-chart-line stat-icon"></i>
                        <div>
                            <div class="card-title-sm">📈 Net Profit</div>
                            <div class="card-value">
                                <fmt:formatNumber value="${netProfit}" pattern="#,###"/> ₫
                            </div>
                            <small style="opacity: 0.8; font-size: 0.75rem;">
                                Revenue - Discounts + Cancellation fee
                            </small>
                        </div>
                    </div>
                </div>
            </div>

            <%-- ==================== REFUNDS & FEES BREAKDOWN ==================== --%>
            <div class="row g-4 mb-4">
                <!-- 👤 USER-CANCELLED -->
                <div class="col-md-3">
                    <div class="stat-card-box bg-gradient-warning position-relative overflow-hidden">
                        <i class="fa-solid fa-user-xmark stat-icon"></i>
                        <div>
                            <div class="card-title-sm">👤 User Cancelled</div>
                            <div class="card-value">
                                <fmt:formatNumber value="${userRefund}" pattern="#,###"/> ₫
                            </div>
                            <small style="opacity: 0.8; font-size: 0.75rem;">
                                70% refund of order value
                            </small>
                        </div>
                    </div>
                </div>

                <!-- 🎭 SHOW CANCELLED -->
                <div class="col-md-3">
                    <div class="stat-card-box bg-gradient-danger position-relative overflow-hidden">
                        <i class="fa-solid fa-circle-exclamation stat-icon"></i>
                        <div>
                            <div class="card-title-sm">🎭 Show Cancelled</div>
                            <div class="card-value">
                                <fmt:formatNumber value="${showCancelledRefund}" pattern="#,###"/> ₫
                            </div>
                            <small style="opacity: 0.8; font-size: 0.75rem;">
                                100% refund + voucher
                            </small>
                        </div>
                    </div>
                </div>

                <!-- 💵 CANCELLATION FEE -->
                <div class="col-md-3">
                    <div class="stat-card-box bg-gradient-pink position-relative overflow-hidden">
                        <i class="fa-solid fa-percent stat-icon"></i>
                        <div>
                            <div class="card-title-sm">💵 Cancellation Fee (30%)</div>
                            <div class="card-value">
                                <fmt:formatNumber value="${cancellationFee}" pattern="#,###"/> ₫
                            </div>
                            <small style="opacity: 0.8; font-size: 0.75rem;">
                                Collected from user cancellations
                            </small>
                        </div>
                    </div>
                </div>

                <!-- 🎟️ DISCOUNTS -->
                <div class="col-md-3">
                    <div class="stat-card-box bg-gradient-primary position-relative overflow-hidden">
                        <i class="fa-solid fa-tags stat-icon"></i>
                        <div>
                            <div class="card-title-sm">🎟️ Discounts</div>
                            <div class="card-value">
                                <fmt:formatNumber value="${totalDiscount}" pattern="#,###"/> ₫
                            </div>
                            <small style="opacity: 0.8; font-size: 0.75rem;">
                                Total discounts applied
                            </small>
                        </div>
                    </div>
                </div>
            </div>

            <%-- ==================== DETAILED ANALYSIS TABLES ==================== --%>
            <div class="row g-4 mb-4">
                <!-- ACTUAL REVENUE CALCULATION DETAILS -->
                <div class="col-lg-6">
                    <div class="panel-box h-100">
                        <div class="section-title">
                            <i class="fa-solid fa-calculator text-success"></i>
                            Actual Revenue Calculation Details
                        </div>

                        <table class="breakdown-table">
                            <tbody>
                                <tr>
                                    <td class="breakdown-label">
                                        <i class="fa-solid fa-plus-circle text-success me-2"></i>
                                        Total collected (PAID)
                                    </td>
                                    <td class="breakdown-value text-success">
                                        +<fmt:formatNumber value="${totalCollected}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                                <tr>
                                    <td class="breakdown-label ps-4">
                                        <i class="fa-solid fa-minus-circle text-danger me-2"></i>
                                        User cancellation refund (70%)
                                    </td>
                                    <td class="breakdown-value text-danger">
                                        -<fmt:formatNumber value="${userRefund}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                                <tr>
                                    <td class="breakdown-label ps-4">
                                        <i class="fa-solid fa-minus-circle text-danger me-2"></i>
                                        Show cancellation refund (100%)
                                    </td>
                                    <td class="breakdown-value text-danger">
                                        -<fmt:formatNumber value="${showCancelledRefund}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                                <tr class="breakdown-total">
                                    <td class="breakdown-label fw-bold">
                                        <i class="fa-solid fa-equals text-primary me-2"></i>
                                        ACTUAL REVENUE
                                    </td>
                                    <td class="breakdown-value text-primary">
                                        <fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                            </tbody>
                        </table>

                        <div class="formula-box">
                            <div class="fw-bold mb-2">📐 Detailed formula:</div>
                            <div class="formula-step">
                                Total collected: <fmt:formatNumber value="${totalCollected}" pattern="#,###"/> ₫
                            </div>
                            <div class="formula-step">
                                Minus user refunds: -<fmt:formatNumber value="${userRefund}" pattern="#,###"/> ₫
                            </div>
                            <div class="formula-step">
                                Minus show refunds: -<fmt:formatNumber value="${showCancelledRefund}" pattern="#,###"/> ₫
                            </div>
                            <div class="fw-bold mt-2" style="color: #34d399;">
                                = <fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> ₫
                            </div>
                        </div>
                    </div>
                </div>

                <!-- NET PROFIT CALCULATION DETAILS -->
                <div class="col-lg-6">
                    <div class="panel-box h-100">
                        <div class="section-title">
                            <i class="fa-solid fa-chart-pie text-purple"></i>
                            Net Profit Calculation Details
                        </div>

                        <table class="breakdown-table">
                            <tbody>
                                <tr>
                                    <td class="breakdown-label">
                                        <i class="fa-solid fa-circle-check text-success me-2"></i>
                                        Actual revenue
                                    </td>
                                    <td class="breakdown-value text-success">
                                        +<fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                                <tr>
                                    <td class="breakdown-label">
                                        <i class="fa-solid fa-circle-plus text-info me-2"></i>
                                        Cancellation fee collected (30%)
                                    </td>
                                    <td class="breakdown-value text-info">
                                        +<fmt:formatNumber value="${cancellationFee}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                                <tr>
                                    <td class="breakdown-label">
                                        <i class="fa-solid fa-minus-circle text-warning me-2"></i>
                                        Discount expense
                                    </td>
                                    <td class="breakdown-value text-warning">
                                        -<fmt:formatNumber value="${totalDiscount}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                                <tr class="breakdown-total">
                                    <td class="breakdown-label fw-bold">
                                        <i class="fa-solid fa-trophy text-warning me-2"></i>
                                        NET PROFIT
                                    </td>
                                    <td class="breakdown-value" style="color: #c084fc;">
                                        <fmt:formatNumber value="${netProfit}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                            </tbody>
                        </table>

                        <div class="formula-box">
                            <div class="fw-bold mb-2">💡 Detailed explanation:</div>
                            <div class="formula-step">
                                Actual revenue: <fmt:formatNumber value="${totalRevenue}" pattern="#,###"/> ₫
                            </div>
                            <div class="formula-step">
                                Plus cancellation fee: +<fmt:formatNumber value="${cancellationFee}" pattern="#,###"/> ₫
                            </div>
                            <div class="formula-step">
                                Minus discounts: -<fmt:formatNumber value="${totalDiscount}" pattern="#,###"/> ₫
                            </div>
                            <div class="fw-bold mt-2" style="color: #c084fc;">
                                = <fmt:formatNumber value="${netProfit}" pattern="#,###"/> ₫
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%-- ==================== CHART & DAILY DETAILS ==================== --%>
            <div class="row g-4 mb-4">
                <!-- CHART -->
                <div class="col-lg-8">
                    <div class="panel-box h-100">
                        <div class="section-title">
                            <i class="fa-solid fa-chart-line text-info"></i>
                            Revenue Chart (Last 7 Days)
                        </div>
                        <div style="height: 350px; width: 100%;">
                            <canvas id="revenueChart"></canvas>
                        </div>
                    </div>
                </div>

                <!-- DAILY DETAILS -->
                <div class="col-lg-4">
                    <div class="panel-box h-100">
                        <div class="section-title">
                            <i class="fa-regular fa-calendar-days text-warning"></i>
                            Daily Details
                        </div>
                        <div class="table-responsive" style="max-height: 420px; overflow-y: auto;">
                            <table class="table table-hover mb-0" style="font-size: 0.9rem;">
                                <thead style="position: sticky; top: 0; background: var(--panel-dark); z-index: 10;">
                                    <tr>
                                        <th>Date</th>
                                        <th class="text-end">Revenue</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${revenueByDate}" var="row">
                                        <tr>
                                            <td>
                                                <i class="fa-regular fa-calendar me-2 text-muted"></i>
                                                <span class="fw-bold">
                                                    <fmt:formatDate value="${row[0]}" pattern="MM/dd/yyyy"/>
                                                </span>
                                            </td>
                                            <td class="text-end">
                                                <span class="profit-badge">
                                                    <fmt:formatNumber value="${row[4]}" pattern="#,###"/> ₫
                                                </span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty revenueByDate}">
                                        <tr>
                                            <td colspan="2" class="text-center py-4 text-muted">
                                                <i class="fa-regular fa-calendar-xmark fa-2x mb-2" style="opacity: 0.3;"></i>
                                                <div>No data available</div>
                                            </td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <%-- ==================== MONTHLY REPORT ==================== --%>
            <div class="panel-box">
                <div class="section-title">
                    <i class="fa-solid fa-layer-group text-primary"></i>
                    Monthly Report
                </div>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead>
                            <tr>
                                <th class="ps-4">Month</th>
                                <th class="text-end pe-4">Total Revenue</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${revenueByMonth}" var="row">
                                <tr>
                                    <td class="ps-4">
                                        <div class="d-flex align-items-center">
                                            <div style="width: 50px; height: 50px; background: rgba(59, 130, 246, 0.15); color: #60a5fa; border-radius: 10px; display: grid; place-items: center; margin-right: 15px;">
                                                <i class="fa-solid fa-calendar-check fa-lg"></i>
                                            </div>
                                            <div>
                                                <div class="fw-bold">Month ${row[1]}</div>
                                                <small class="text-muted">Year ${row[0]}</small>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="text-end pe-4 fw-bold fs-5 text-white">
                                        <fmt:formatNumber value="${row[2]}" pattern="#,###"/> ₫
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty revenueByMonth}">
                                <tr>
                                    <td colspan="2" class="text-center py-5 text-muted">
                                        <i class="fa-regular fa-folder-open fa-3x mb-3" style="opacity: 0.2;"></i>
                                        <div>No monthly transaction data</div>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Data for Chart.js -->
    <script>
        // Prepare data from JSP for JavaScript
        const dates = [];
        const revenues = [];

        <c:forEach items="${revenueByDate}" var="row">
            dates.push('<fmt:formatDate value="${row[0]}" pattern="MM/dd"/>');
            revenues.push(${row[4]}); // Column 4: ActualRevenue
        </c:forEach>
    </script>

    <!-- Custom JS -->
    <script src="${pageContext.request.contextPath}/js/admin/revenue-list.js"></script>
</body>
</html>
