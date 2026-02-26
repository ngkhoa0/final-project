// ✅ I18N messages (sẽ được set từ JSP)
window.I18N = window.I18N || {};
window.I18N.seats = window.I18N.seats || {};

//// ✅ Fallback (nếu JSP chưa inject i18n)
const __SEAT_FALLBACK = {
    pleaseLogin: "⚠️ Please login to book tickets",
    selectScheduleFirst: "⚠️ Please select a schedule first",
    seatNotAvailable: "❌ This seat is not available",
    expiredRemoved: "⚠️ Some seats have expired and were removed from your cart.",
    only30s: "⏰ Only 30 seconds left! Please checkout now.",
    only10s: "🚨 Only 10 seconds left! Seats will be released.",
    timeoutUpdating: "⏰ Time's up! Updating...",
    lockedPrefix: "⚠️ ",
    expiredClearedCount: "⏰ Time's up! {0} seat(s) have been released."
};

// ✅ i18n getter (dot-path inside window.I18N)
function i18n(path, fallback = "") {
    try {
        const parts = (path || "").split(".");
        let cur = window.I18N;
        for (const p of parts) {
            if (!cur || typeof cur !== "object") return fallback;
            cur = cur[p];
        }
        if (typeof cur === "string" && cur.trim() !== "") return cur;
    } catch (_) {}
    return fallback;
}

// ✅ simple formatter: replace {0}, {1}...
function fmt(template, ...args) {
    return String(template || "").replace(/\{(\d+)\}/g, (m, idx) => {
        const i = Number(idx);
        return Number.isFinite(i) && i < args.length ? String(args[i]) : m;
    });
}

// ✅ message map (1 nơi duy nhất để gọi)
const MSG = {
    pleaseLogin: () => i18n("seats.pleaseLogin", __SEAT_FALLBACK.pleaseLogin),
    selectScheduleFirst: () => i18n("seats.selectScheduleFirst", __SEAT_FALLBACK.selectScheduleFirst),
    seatNotAvailable: () => i18n("seats.seatNotAvailable", __SEAT_FALLBACK.seatNotAvailable),

    expiredRemoved: () => i18n("seats.expiredRemoved", __SEAT_FALLBACK.expiredRemoved),
    only30s: () => i18n("seats.only30s", __SEAT_FALLBACK.only30s),
    only10s: () => i18n("seats.only10s", __SEAT_FALLBACK.only10s),
    timeoutUpdating: () => i18n("seats.timeoutUpdating", __SEAT_FALLBACK.timeoutUpdating),

    lockedPrefix: () => i18n("seats.lockedPrefix", __SEAT_FALLBACK.lockedPrefix),
    expiredClearedCount: (n) => fmt(i18n("seats.expiredClearedCount", __SEAT_FALLBACK.expiredClearedCount), n)
};

// ✅ Cart size (sẽ được set từ JSP)
let cartSize = 0;

// ✅ Booking locked flag (sẽ được set từ JSP)
let isBookingLocked = false;
let bookingMessage = "";

// ✅ Thời gian còn lại từ server (milliseconds)
let timeRemainingMs = 0;

// ✅ Biến toàn cục để lưu interval
let timerInterval = null;

window.onload = function () {
    // 🔥 Kiểm tra nếu có cart nhưng không có thời gian còn lại
    // → Có thể ghế đã hết hạn và bị xóa bởi backend
    if (cartSize > 0 && timeRemainingMs <= 0) {
        console.warn('⚠️ Cart has items but no valid reservation time - seats may have expired');
        showNotification(MSG.expiredRemoved());

        // Không start timer
        return;
    }

    // Chỉ start timer nếu có ghế VÀ có thời gian hợp lệ
    if (cartSize > 0 && timeRemainingMs > 0) {
        startTimer();
    }

    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('openLogin') === 'true') {
        showNotification(MSG.pleaseLogin());
    }
};

/* ========================================================================
   🔥 FIX CHÍNH: Timer với auto-clear khi hết hạn
======================================================================== */
function startTimer() {
    const timerEl = document.getElementById('cartTimer');
    if (timerEl) timerEl.style.display = 'flex';

    // ✅ Tính thời gian ban đầu
    let timeInSeconds;

    if (timeRemainingMs > 0) {
        timeInSeconds = Math.floor(timeRemainingMs / 1000);
    } else {
        timeInSeconds = 60; // Fallback: 1 phút
    }

    // ✅ Cập nhật UI ngay lập tức
    updateTimerDisplay(timeInSeconds);

    // ✅ Clear interval cũ nếu có
    if (timerInterval) {
        clearInterval(timerInterval);
    }

    // ✅ Đếm ngược mỗi giây
    timerInterval = setInterval(() => {
        timeInSeconds--;

        // 🔥 KHI HẾT THỜI GIAN
        if (timeInSeconds <= 0) {
            clearInterval(timerInterval);
            handleTimeout();
            return;
        }

        updateTimerDisplay(timeInSeconds);

        // ✅ Cảnh báo khi còn 30 giây
        if (timeInSeconds === 30) {
            showNotification(MSG.only30s());
        }

        // ✅ Cảnh báo khi còn 10 giây
        if (timeInSeconds === 10) {
            showNotification(MSG.only10s());
        }

    }, 1000);
}

/* ========================================================================
   🔥 XỬ LÝ KHI HẾT THỜI GIAN
======================================================================== */
function handleTimeout() {
    // Ẩn timer
    const timerEl = document.getElementById('cartTimer');
    if (timerEl) {
        timerEl.style.display = 'none';
    }

    // 🔥 OPTION 1: Reload trang để cập nhật UI (ĐƠN GIẢN NHẤT)
    showNotification(MSG.timeoutUpdating());

    setTimeout(() => {
        location.reload();
    }, 1500);

    // 🔥 OPTION 2: Xóa tất cả ghế in-cart khỏi UI (KHÔNG RELOAD)
    // Bỏ comment dòng dưới nếu muốn dùng option 2 thay vì reload
    // clearExpiredSeatsFromUI();
}

/* ========================================================================
   🔥 XÓA GHẾ HẾT HẠN KHỎI UI (KHÔNG RELOAD)
======================================================================== */
function clearExpiredSeatsFromUI() {
    // Tìm tất cả ghế có class "in-cart"
    const expiredSeats = document.querySelectorAll('.seat.in-cart');

    if (expiredSeats.length > 0) {
        showNotification(MSG.expiredClearedCount(expiredSeats.length));

        // Xóa class "in-cart" và reset trạng thái
        expiredSeats.forEach(seat => {
            seat.classList.remove('in-cart');

            // Thêm hiệu ứng fade out
            seat.style.transition = 'all 0.5s ease';
            seat.style.opacity = '0.5';

            setTimeout(() => {
                seat.style.opacity = '1';
            }, 500);
        });

        // Reset cart size
        cartSize = 0;
        updateCartBadge();

        // Ẩn timer
        const timerEl = document.getElementById('cartTimer');
        if (timerEl) {
            timerEl.style.display = 'none';
        }
    }
}

/* ========================================================================
   Cập nhật hiển thị timer
======================================================================== */
function updateTimerDisplay(seconds) {
    const minutes = Math.floor(seconds / 60);
    const secs = seconds % 60;

    const timeSpan = document.getElementById('timeRemaining');
    if (timeSpan) {
        timeSpan.innerText = minutes + ':' + (secs < 10 ? '0' : '') + secs;

        // ✅ Đổi màu khi sắp hết thời gian
        if (seconds <= 10) {
            timeSpan.style.color = '#ff4444'; // Đỏ khi còn 10 giây
            timeSpan.style.animation = 'pulse 1s infinite';
        } else if (seconds <= 30) {
            timeSpan.style.color = '#ffaa00'; // Vàng cam khi còn 30 giây
        } else {
            timeSpan.style.color = 'var(--gold-primary)'; // Vàng bình thường
        }
    }
}

/* ========================================================================
   Cập nhật badge số lượng giỏ hàng
======================================================================== */
function updateCartBadge() {
    const cartLink = document.querySelector('.btn-cart');
    if (cartLink) {
        // Tìm phần text hiển thị số lượng
        const match = cartLink.textContent.match(/\((\d+)\)/);
        if (match) {
            cartLink.textContent = cartLink.textContent.replace(/\(\d+\)/, `(${cartSize})`);
        }
    }
}

/* ========================================================================
   Đổi suất diễn
======================================================================== */
function changeSchedule() {
    const id = document.getElementById('scheduleSelect').value;
    if (id) {
        window.location.href = '?scheduleId=' + id;
    } else {
        window.location.href = window.location.pathname;
    }
}

/* ========================================================================
   Chọn ghế
======================================================================== */
function selectSeat(el, seatId, price) {
    const schedId = document.getElementById('scheduleSelect').value;

    if (!schedId) {
        showNotification(MSG.selectScheduleFirst());
        const sel = document.getElementById('scheduleSelect');
        sel.focus();
        sel.style.borderColor = 'red';
        setTimeout(() => sel.style.borderColor = 'var(--gold-dark)', 1000);
        return;
    }

    // 🔒 CHẶN NẾU SUẤT DIỄN BỊ KHÓA
    if (isBookingLocked) {
        showNotification(MSG.lockedPrefix() + (bookingMessage || ""));
        return;
    }

    if (el.dataset.booked === 'true') {
        showNotification(MSG.seatNotAvailable());
        return;
    }

    el.style.transform = "scale(0.8)";
    setTimeout(() => {
        document.getElementById('inputSeatId').value = seatId;
        document.getElementById('inputScheduleId').value = schedId;
        document.getElementById('inputPrice').value = price;
        document.getElementById('bookingForm').submit();
    }, 100);
}

/* ========================================================================
   Hiển thị thông báo
======================================================================== */
function showNotification(message) {
    const notif = document.getElementById('notification');
    notif.innerText = message;
    notif.style.display = 'block';
    notif.style.opacity = '1';

    setTimeout(() => {
        notif.style.opacity = '0';
        setTimeout(() => {
            notif.style.display = 'none';
        }, 400);
    }, 3000);
}

/* ========================================================================
   CSS cho animation pulse
======================================================================== */
const style = document.createElement('style');
style.textContent = `
    @keyframes pulse {
        0%, 100% { opacity: 1; }
        50% { opacity: 0.5; }
    }
`;
document.head.appendChild(style);
