<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- ✅ i18n bundle -->
<fmt:setBundle basename="i18n.messages" />

<%-- ✅ LOGIC FIX (User requirement):
     If a Show is "Cancelled" (tạm ngưng) => DO NOT show its schedules on user page.
     When the show has schedules again (status becomes Upcoming/Ongoing via realtime sync) => schedules will display normally.
     NOTE: This only filters display data, does NOT change any existing business logic.
--%>
<%
    java.util.List<?> raw = (java.util.List<?>) request.getAttribute("schedules");
    java.util.List<mypack.ShowSchedule> visible = new java.util.ArrayList<>();
    if (raw != null) {
        for (Object o : raw) {
            if (!(o instanceof mypack.ShowSchedule)) {
                continue;
            }
            mypack.ShowSchedule sc = (mypack.ShowSchedule) o;
            if (sc == null || sc.getShowID() == null) {
                continue;
            }

            String showStatus = null;
            try {
                showStatus = sc.getShowID().getStatus();
            } catch (Exception ignored) {
            }

            // ✅ Hide schedules if show is Cancelled (tạm ngưng)
            if (showStatus != null && showStatus.trim().equalsIgnoreCase("Cancelled")) {
                continue;
            }

            visible.add(sc);
        }
    }
    request.setAttribute("visibleSchedules", visible);
%>

<jsp:include page="/WEB-INF/views/layout/header.jsp" />

<style>
    .schedule-container {
        max-width: 1100px;
        margin: 50px auto;
        font-family: 'Playfair Display', serif;
        background-color: #fff;
        border-radius: 8px;
        box-shadow: 0 5px 25px rgba(0,0,0,0.1);
        padding-bottom: 20px;
    }

    .page-title {
        background: #111;
        color: #d4af37;
        padding: 25px;
        margin: 0;
        text-align: center;
        text-transform: uppercase;
        letter-spacing: 2px;
        font-size: 2rem;
        border-radius: 8px 8px 0 0;
    }

    .table-responsive {
        width: 100%;
        overflow-x: auto;
    }

    .schedule-table {
        width: 100%;
        border-collapse: collapse;
        min-width: 600px;
    }

    .schedule-table th {
        background-color: #f8f8f8;
        color: #111;
        font-weight: 700;
        padding: 18px 15px;
        text-align: center;
        border-bottom: 2px solid #d4af37;
        font-family: 'Playfair Display', serif;
    }

    .schedule-table td {
        padding: 20px 15px;
        border-bottom: 1px solid #eee;
        vertical-align: middle;
        color: #333;
    }

    .schedule-table tr:hover {
        background-color: #fffbf0;
        transition: 0.3s;
    }

    .date-day {
        font-weight: 700;
        font-size: 1.2rem;
        color: #111;
        text-transform: capitalize;
        margin-bottom: 4px;
    }

    .time-badge {
        display: inline-block;
        background: #111;
        color: #d4af37;
        padding: 6px 15px;
        border-radius: 30px;
        font-weight: bold;
        margin-top: 8px;
        font-size: 0.9rem;
        box-shadow: 0 3px 6px rgba(0,0,0,0.2);
    }

    .thumb-img {
        width: 90px;
        height: 125px;
        object-fit: cover;
        border-radius: 4px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        transition: transform 0.3s;
    }
    .thumb-img:hover {
        transform: scale(1.05);
    }

    .show-title-link {
        font-size: 1.3rem;
        font-weight: 700;
        color: #111;
        text-decoration: none;
        display: inline-block;
        margin-bottom: 8px;
        transition: color 0.3s;
        cursor: pointer;
    }
    .show-title-link:hover {
        color: #d4af37;
    }

    .btn-book {
        display: inline-block;
        padding: 10px 30px;
        background: linear-gradient(135deg, #d4af37, #C5A028);
        color: #000;
        text-decoration: none;
        border-radius: 50px;
        font-weight: 700;
        transition: all 0.3s ease;
        white-space: nowrap;
        box-shadow: 0 4px 10px rgba(212, 175, 55, 0.3);
    }
    .btn-book:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(212, 175, 55, 0.5);
    }

    /* ====== ADDED: dropdown schedules ====== */
    .schedule-dropdown {
        display: none;
        background: #fffdf6;
        border: 1px solid #f1e3bd;
        border-radius: 8px;
        padding: 14px 14px;
        margin-top: 10px;
    }

    .schedule-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 14px;
        padding: 10px 0;
        border-bottom: 1px dashed #e9e0c7;
    }

    .schedule-row:last-child {
        border-bottom: none;
    }

    .schedule-time {
        text-align: left;
        min-width: 240px;
        color: #333;
    }

    .schedule-time small {
        color: #666;
        font-style: italic;
        display: block;
        margin-top: 4px;
    }

    .schedule-toggle-hint {
        font-size: 0.9rem;
        color: #888;
        margin-top: 6px;
    }

    .toggle-icon {
        display: inline-block;
        margin-left: 8px;
        transition: transform 0.2s ease;
    }
    .toggle-open .toggle-icon {
        transform: rotate(180deg);
    }

    /* ✅ Fix rowspan gap: create invisible rows to satisfy rowspan without adding whitespace */
    .ghost-row td {
        padding: 0 !important;
        border: none !important;
        height: 0 !important;
        line-height: 0 !important;
        font-size: 0 !important;
    }
</style>

<div class="schedule-container">
    <h2 class="page-title"><fmt:message key="schedule.pageTitle"/></h2>

    <c:if test="${empty visibleSchedules}">
        <div style="padding: 60px; text-align: center; color: #666;">
            <i class="fa fa-calendar-times-o" style="font-size: 3rem; margin-bottom: 15px; color: #ccc;"></i>
            <p style="font-size: 1.1rem;"><fmt:message key="schedule.empty"/></p>
        </div>
    </c:if>

    <c:if test="${not empty visibleSchedules}">
        <div class="table-responsive">
            <table class="schedule-table">
                <thead>
                    <tr>
                        <!-- ✅ POSTER ra đầu -->
                        <th style="width: 18%"><fmt:message key="schedule.table.poster"/></th>

                        <!-- ✅ Vở diễn chuyển qua chỗ cột đặt vé -->
                        <th style="width: 82%; text-align: left; padding-left: 20px;"><fmt:message key="schedule.table.show"/></th>
                    </tr>
                </thead>

                <tbody>
                    <c:set var="prevShowId" value="-1" />

                    <c:forEach var="sc" items="${visibleSchedules}" varStatus="st">
                        <c:set var="curShowId" value="${sc.showID.showID}" />

                        <!-- Nếu show mới => render 1 dòng chính (poster + title) -->
                        <c:if test="${curShowId != prevShowId}">
                            <!-- ✅ tính rowspan cho show này (số lịch của show) -->
                            <c:set var="rs" value="0" />
                            <c:forEach var="x" items="${visibleSchedules}">
                                <c:if test="${x.showID.showID == curShowId}">
                                    <c:set var="rs" value="${rs + 1}" />
                                </c:if>
                            </c:forEach>
                            <!-- nếu vì lý do nào đó rs = 0 thì vẫn để 1 để tránh rowspan=0 -->
                            <c:if test="${rs == 0}"><c:set var="rs" value="1" /></c:if>

                            <!-- (giữ nguyên logic cũ) tính rowspan cho show này -->
                            <c:set var="rs" value="0" />
                            <c:forEach var="x" items="${visibleSchedules}">
                                <c:if test="${x.showID.showID == curShowId}">
                                    <c:set var="rs" value="${rs + 1}" />
                                </c:if>
                            </c:forEach>

                            <tr>
                                <!-- ✅ Poster hiển thị 1 lần (mỗi show 1 dòng) -->
                                <td style="text-align:center;">
                                    <c:choose>
                                        <c:when test="${not empty sc.showID.showImage}">
                                            <img src="${pageContext.request.contextPath}/${sc.showID.showImage}"
                                                 alt="<fmt:message key='schedule.posterAlt'/>"
                                                 class="thumb-img" />
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://via.placeholder.com/100x140"
                                                 alt="<fmt:message key='schedule.posterAlt'/>"
                                                 class="thumb-img" />
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <!-- ✅ Cột Vở diễn (thay vị trí đặt vé cũ) -->
                                <td style="text-align:left; padding-left:20px;">
                                    <a class="show-title-link"
                                       data-toggle="dropdown-${curShowId}"
                                       id="toggle-${curShowId}">
                                        ${sc.showID.showName}
                                        <span class="toggle-icon">▼</span>
                                    </a>

                                    <div style="font-size: 0.95rem; color: #555;">
                                        <i class="fa fa-map-marker" style="color:#d4af37; margin-right: 5px;"></i>
                                        <fmt:message key="schedule.venue.royalStage"/>
                                    </div>

                                    <div style="font-size: 0.9rem; color: #777; margin-top: 5px;">
                                        <fmt:message key="schedule.durationLabel"/>: ${sc.showID.durationMinutes} <fmt:message key="common.minutes"/>
                                    </div>

                                    <div class="schedule-toggle-hint">
                                        <fmt:message key="schedule.toggleHint"/>
                                    </div>

                                    <!-- ✅ Dropdown: chứa toàn bộ lịch + nút chọn ghế -->
                                    <div class="schedule-dropdown" id="dropdown-${curShowId}">
                                        <c:forEach var="s2" items="${visibleSchedules}">
                                            <c:if test="${s2.showID.showID == curShowId}">
                                                <div class="schedule-row">
                                                    <div class="schedule-time">
                                                        <b><fmt:formatDate value="${s2.showTime}" pattern="EEEE"/></b>
                                                        <small>
                                                            <fmt:message key="schedule.dateWithDot">
                                                                <fmt:param>
                                                                    <fmt:formatDate value="${s2.showTime}" pattern="dd/MM/yyyy"/>
                                                                </fmt:param>
                                                                <fmt:param>
                                                                    <fmt:formatDate value="${s2.showTime}" pattern="HH:mm"/>
                                                                </fmt:param>
                                                            </fmt:message>
                                                        </small>
                                                    </div>

                                                    <div>
                                                        <%-- ✅ Tính ngày mở bán vé (60 ngày trước suất diễn) --%>
                                                        <%
                                                            mypack.ShowSchedule s2 = (mypack.ShowSchedule) pageContext.getAttribute("s2");
                                                            java.util.Date showTime = s2.getShowTime();
                                                            java.util.Calendar cal = java.util.Calendar.getInstance();
                                                            cal.setTime(showTime);
                                                            cal.add(java.util.Calendar.DAY_OF_MONTH, -60); // Trừ 60 ngày
                                                            java.util.Date ticketOpenDate = cal.getTime();
                                                            java.util.Date now = new java.util.Date();
                                                            boolean canBook = now.after(ticketOpenDate);
                                                            pageContext.setAttribute("canBook", canBook);
                                                            pageContext.setAttribute("ticketOpenDate", ticketOpenDate);
                                                        %>

                                                        <c:choose>
                                                            <c:when test="${canBook}">
                                                                <%-- ✅ Đã tới ngày mở bán → hiển thị nút Chọn Ghế --%>
                                                                <a href="${pageContext.request.contextPath}/seats/layout?id=${s2.scheduleID}"
                                                                   class="btn-book">
                                                                    <fmt:message key="schedule.chooseSeat"/>
                                                                </a>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <%-- ✅ Chưa tới ngày mở bán --%>
                                                                <div style="text-align: center;">
                                                                    <div style="
                                                                         display: inline-block;
                                                                         padding: 8px 20px;
                                                                         background: #f0f0f0;
                                                                         color: #666;
                                                                         border-radius: 50px;
                                                                         font-weight: 600;
                                                                         font-size: 0.85rem;
                                                                         border: 1px dashed #ccc;
                                                                         ">
                                                                        🔒 <fmt:message key="showDetail.action.ticketsNotOnSale"/>
                                                                    </div>
                                                                    <div style="
                                                                         margin-top: 6px;
                                                                         font-size: 0.8rem;
                                                                         color: #888;
                                                                         font-style: italic;
                                                                         ">
                                                                        <!-- (chưa có key "Mở bán từ" trong list bạn đưa, nên giữ nguyên label) -->
                                                                      <fmt:message key="schedule.openFrom"/> <fmt:formatDate value="${ticketOpenDate}" pattern="dd/MM/yyyy"/>

                                                                    </div>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </div>
                                            </c:if>
                                        </c:forEach>
                                    </div>
                                </td>
                            </tr>

                            <!-- ✅ tạo các dòng ẩn để rowspan không làm giãn bảng khi dùng dropdown -->
                            <c:if test="${rs > 1}">
                                <c:forEach begin="2" end="${rs}" var="i">
                                    <tr class="ghost-row"><td></td></tr>
                                </c:forEach>
                            </c:if>
                        </c:if>

                        <!-- Nếu cùng show => không render gì thêm (vì poster đã rowspan, lịch đã nằm trong dropdown) -->
                        <c:set var="prevShowId" value="${curShowId}" />
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <!-- ✅ GIỮ NGUYÊN PHÂN TRANG -->
        <c:if test="${totalPages > 1}">
            <div style="padding: 30px; text-align: center; border-top: 1px solid #eee;">
                <ul style="list-style:none; display:inline-flex; gap:8px; padding:0; align-items: center;">
                    <c:if test="${currentPage > 1}">
                        <li>
                            <a href="?page=${currentPage - 1}" class="btn-book" style="padding: 8px 15px;">«</a>
                        </li>
                    </c:if>

                    <c:forEach begin="1" end="${totalPages}" var="i">
                        <li>
                            <a href="?page=${i}"
                               class="btn-book"
                               style="padding: 8px 15px; ${i == currentPage ? 'background:#111; color:#d4af37; cursor:default;' : 'background:#f0f0f0; color:#333; box-shadow:none;'}">
                                ${i}
                            </a>
                        </li>
                    </c:forEach>

                    <c:if test="${currentPage < totalPages}">
                        <li>
                            <a href="?page=${currentPage + 1}" class="btn-book" style="padding: 8px 15px;">»</a>
                        </li>
                    </c:if>
                </ul>
            </div>
        </c:if>
    </c:if>
</div>

<script>
    // Toggle dropdown lịch theo show
    document.addEventListener("DOMContentLoaded", function () {
        const links = document.querySelectorAll(".show-title-link[data-toggle]");
        links.forEach(function (a) {
            a.addEventListener("click", function (e) {
                e.preventDefault();
                const id = a.getAttribute("data-toggle");
                const box = document.getElementById(id);
                if (!box) return;

                const isOpen = box.style.display === "block";
                // đóng tất cả dropdown khác
                document.querySelectorAll(".schedule-dropdown").forEach(function (x) {
                    x.style.display = "none";
                });
                document.querySelectorAll(".show-title-link").forEach(function (x) {
                    x.classList.remove("toggle-open");
                });

                // toggle cái hiện tại
                if (!isOpen) {
                    box.style.display = "block";
                    a.classList.add("toggle-open");
                } else {
                    box.style.display = "none";
                    a.classList.remove("toggle-open");
                }
            });
        });
    });
</script>

<jsp:include page="/WEB-INF/views/layout/footer.jsp" />
