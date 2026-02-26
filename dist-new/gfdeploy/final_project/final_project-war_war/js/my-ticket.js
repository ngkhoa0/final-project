// ===== MY-TICKET.JS (i18n ready) =====

const I18N = (window.I18N_MY_TICKET || {});
const t = (key, fallback = '') => (I18N[key] != null ? I18N[key] : fallback);

// {placeholder} replace
const fmt = (template, params = {}) =>
    String(template || '').replace(/\{(\w+)\}/g, (_, k) => (params[k] != null ? params[k] : ''));

const LOCALE = I18N.locale || document.documentElement.lang || 'vi';

// ===== PAGINATION =====
const itemsPerPage = 5;
const tickets = Array.from(document.querySelectorAll('.ticket-card'));
const paginationContainer = document.getElementById('pagination');
const totalPages = Math.ceil(tickets.length / itemsPerPage);
let currentPage = 1;

function showPage(page) {
    currentPage = page;
    const start = (page - 1) * itemsPerPage;
    const end = start + itemsPerPage;

    tickets.forEach((ticket, index) => {
        if (index >= start && index < end) {
            ticket.classList.add('visible');
            ticket.style.display = 'block';
        } else {
            ticket.classList.remove('visible');
            ticket.style.display = 'none';
        }
    });

    renderPagination();
}

function renderPagination() {
    if (!paginationContainer) return;

    paginationContainer.innerHTML = '';
    if (totalPages <= 1) return;

    for (let i = 1; i <= totalPages; i++) {
        const btn = document.createElement('button');
        btn.innerText = i;
        btn.className = 'page-btn ' + (i === currentPage ? 'active' : '');
        btn.onclick = function () { showPage(i); };
        paginationContainer.appendChild(btn);
    }
}

if (tickets.length > 0) showPage(1);

// ===== HELPER FUNCTIONS =====
function formatMoneyVND(num) {
    // Show VND but format by current locale
    try {
        return new Intl.NumberFormat(LOCALE, { style: 'currency', currency: 'VND' }).format(num);
    } catch (e) {
        // fallback
        return (Math.round(num) || 0).toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".") + " ₫";
    }
}

// ===== VIEW TICKET MODAL =====
let countdownInterval;

function startCountdown(showTimeString) {
    if (countdownInterval) clearInterval(countdownInterval);

    const showTime = new Date(showTimeString).getTime();
    const timerElement = document.getElementById('tktCountdown');
    const boxElement = document.querySelector('.countdown-box');

    countdownInterval = setInterval(function () {
        const now = new Date().getTime();
        const distance = showTime - now;

        if (distance < 0) {
            clearInterval(countdownInterval);
            if (timerElement) {
                timerElement.innerHTML = t('countdownEnded', 'ONGOING / ENDED');
                timerElement.style.color = "#888";
            }
            if (boxElement) {
                boxElement.style.background = "#eee";
                boxElement.style.borderColor = "#ddd";
                boxElement.style.color = "#555";
            }
            return;
        }

        const days = Math.floor(distance / (1000 * 60 * 60 * 24));
        const hours = Math.floor((distance % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
        const minutes = Math.floor((distance % (1000 * 60 * 60)) / (1000 * 60));
        const seconds = Math.floor((distance % (1000 * 60)) / 1000);

        // Keep your original style (d/h/m/s) – not language-specific abbreviations
        let display = "";
        if (days > 0) display += days + "d ";
        display += hours + "h " + minutes + "m " + seconds + "s";

        if (timerElement) timerElement.innerHTML = display;
    }, 1000);
}

function openViewTicketModal(showName, date, time, seats, count, qrUrl, showTimeISO) {
    const elShow = document.getElementById('tktShowName');
    const elDate = document.getElementById('tktDate');
    const elTime = document.getElementById('tktTime');
    const elSeats = document.getElementById('tktSeats');
    const elCount = document.getElementById('tktCount');
    const elQr = document.getElementById('tktQrImage');
    const modal = document.getElementById('viewTicketModal');

    if (elShow) elShow.innerText = showName;
    if (elDate) elDate.innerText = date;
    if (elTime) elTime.innerText = time;
    if (elSeats) elSeats.innerText = seats;
    if (elCount) elCount.innerText = count;
    if (elQr) elQr.src = qrUrl;

    startCountdown(showTimeISO);
    if (modal) modal.style.display = 'flex';
}

function closeViewTicketModal() {
    const modal = document.getElementById('viewTicketModal');
    if (modal) modal.style.display = 'none';
    if (countdownInterval) clearInterval(countdownInterval);
}

// ===== CANCEL MODAL =====
function openCancelModal(orderId, showTimeMillis, originalTotal, finalPaid, hasDiscount) {
    const modal = document.getElementById('cancelModal');
    const modalBody = document.getElementById('modalBody');
    const cancelForm = document.getElementById('cancelForm');

    const orderIdEl = document.getElementById('modalOrderId');
    if (orderIdEl) orderIdEl.value = orderId;

    // Voucher case
    if (hasDiscount && hasDiscount > 0) {
        if (modalBody) {
            modalBody.innerHTML =
                '<div style="background:rgba(245,158,11,0.15); padding:20px; border-radius:8px; text-align:center; color:#f59e0b; border: 1px solid rgba(245,158,11,0.3);">' +
                '<i class="fa-solid fa-ticket" style="font-size: 2em; margin-bottom: 10px;"></i><br>' +
                '<strong>' + t('cancelVoucherTitle', 'Cannot cancel tickets with voucher') + '</strong><br>' +
                '<span style="font-size:0.9em; opacity:0.8;">' + t('cancelVoucherDesc', 'This ticket used a discount code.') + ' ' +
                fmt(t('cancelVoucherHotline', 'Please contact hotline {hotline} for support.'), { hotline: '1900-xxxx' }) +
                '</span>' +
                '</div>';
        }
        if (cancelForm) cancelForm.style.display = 'none';
        if (modal) modal.style.display = 'flex';
        return;
    }

    const now = new Date().getTime();
    const diffHours = (showTimeMillis - now) / (1000 * 60 * 60);

    if (diffHours < 24) {
        if (modalBody) {
            modalBody.innerHTML =
                '<div style="background:rgba(231,76,60,0.15); padding:20px; border-radius:8px; text-align:center; color:#ff6b6b; border: 1px solid rgba(231,76,60,0.3);">' +
                '<i class="fa-solid fa-circle-exclamation" style="font-size: 2em; margin-bottom: 10px;"></i><br>' +
                '<strong>' + t('cancelNotAllowedTitle', 'Cannot cancel ticket') + '</strong><br>' +
                '<span style="font-size:0.9em; opacity:0.8;">' + t('cancelNotAllowedDesc', 'Showtime is within the next 24 hours.') + '</span>' +
                '</div>';
        }
        if (cancelForm) cancelForm.style.display = 'none';
    } else {
        const refund = finalPaid * 0.7;
        const fee = finalPaid * 0.3;

        let html = '<div class="calc-box">';
        html += '<div class="calc-row"><span>' + t('paidLabel', 'Paid:') + '</span> <span>' + formatMoneyVND(finalPaid) + '</span></div>';
        html += '<div class="calc-row" style="color:#e74c3c;"><span>' + t('cancelFeeLabel', 'Cancellation fee (30%):') + '</span> <span>-' + formatMoneyVND(fee) + '</span></div>';
        html += '<div class="calc-row refund"><span>' + t('refundLabel', 'REFUND:') + '</span> <span>' + formatMoneyVND(refund) + '</span></div>';
        html += '</div>';
        html += '<p style="font-size:0.85em; color:#888; font-style: italic;">' + t('refundNote', '*Refund will be returned in 3–7 business days.') + '</p>';

        if (modalBody) modalBody.innerHTML = html;
        if (cancelForm) cancelForm.style.display = 'block';
    }

    if (modal) modal.style.display = 'flex';
}

function closeCancelModal() {
    const modal = document.getElementById('cancelModal');
    if (modal) modal.style.display = 'none';
}

// ===== FEEDBACK MODAL =====
let selectedRating = 5;

function openFeedbackModal(scheduleId, showName) {
    const scheduleEl = document.getElementById('feedbackScheduleId');
    const showNameEl = document.getElementById('feedbackShowName');
    const modal = document.getElementById('feedbackModal');

    if (scheduleEl) scheduleEl.value = scheduleId;
    if (showNameEl) showNameEl.innerText = showName;
    if (modal) modal.style.display = 'flex';

    // Reset form
    const form = document.getElementById('feedbackForm');
    if (form) form.reset();

    const ratingInput = document.getElementById('feedbackRating');
    if (ratingInput) ratingInput.value = '5';

    const msg = document.getElementById('feedbackMessage');
    if (msg) msg.style.display = 'none';

    updateStarRating(5);
}

function closeFeedbackModal() {
    const modal = document.getElementById('feedbackModal');
    if (modal) modal.style.display = 'none';
}

// Star rating handlers
document.addEventListener('DOMContentLoaded', function () {
    const starRatingContainer = document.querySelector('.star-rating');
    if (!starRatingContainer) return;

    document.querySelectorAll('.star-rating i').forEach(star => {
        star.addEventListener('click', function () {
            selectedRating = parseInt(this.getAttribute('data-rating'), 10);
            const input = document.getElementById('feedbackRating');
            if (input) input.value = String(selectedRating);
            updateStarRating(selectedRating);
        });

        star.addEventListener('mouseenter', function () {
            const hoverRating = parseInt(this.getAttribute('data-rating'), 10);
            updateStarRating(hoverRating, true);
        });
    });

    starRatingContainer.addEventListener('mouseleave', function () {
        updateStarRating(selectedRating);
    });
});

function updateStarRating(rating, isHover = false) {
    const stars = document.querySelectorAll('.star-rating i');
    const ratingText = document.getElementById('ratingText');

    stars.forEach((star, index) => {
        if (index < rating) star.classList.add('active');
        else star.classList.remove('active');
    });

    if (!isHover && ratingText) {
        const texts = {
            1: t('rating1', 'Very bad'),
            2: t('rating2', 'Bad'),
            3: t('rating3', 'Okay'),
            4: t('rating4', 'Good'),
            5: t('rating5', 'Excellent!')
        };
        ratingText.innerText = texts[rating] || t('ratingDefault', 'Select a rating');
    }
}

// Submit feedback form
document.addEventListener('DOMContentLoaded', function () {
    const feedbackForm = document.getElementById('feedbackForm');
    if (!feedbackForm) return;

    feedbackForm.addEventListener('submit', function (e) {
        e.preventDefault();

        const btn = document.querySelector('.btn-submit-feedback');
        const messageDiv = document.getElementById('feedbackMessage');

        if (btn) {
            btn.disabled = true;
            btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> ' + t('sending', 'Sending...');
        }

        const formData = new FormData(this);
        const contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf('/', 1));

        fetch(contextPath + '/feedback', {
            method: 'POST',
            body: new URLSearchParams(formData)
        })
            .then(response => response.json())
            .then(data => {
                if (btn) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-paper-plane"></i> ' + t('sendFeedback', 'Send feedback');
                }

                if (messageDiv) {
                    messageDiv.style.display = 'block';
                    if (data.success) {
                        messageDiv.style.background = 'rgba(46, 204, 113, 0.2)';
                        messageDiv.style.border = '1px solid #2ecc71';
                        messageDiv.style.color = '#2ecc71';
                        messageDiv.innerHTML = '<i class="fa-solid fa-check-circle"></i> ' + data.message;

                        setTimeout(() => {
                            closeFeedbackModal();
                            location.reload();
                        }, 2000);
                    } else {
                        messageDiv.style.background = 'rgba(231, 76, 60, 0.2)';
                        messageDiv.style.border = '1px solid #e74c3c';
                        messageDiv.style.color = '#e74c3c';
                        messageDiv.innerHTML = '<i class="fa-solid fa-times-circle"></i> ' + data.message;
                    }
                }
            })
            .catch(() => {
                if (btn) {
                    btn.disabled = false;
                    btn.innerHTML = '<i class="fa-solid fa-paper-plane"></i> ' + t('sendFeedback', 'Send feedback');
                }

                if (messageDiv) {
                    messageDiv.style.display = 'block';
                    messageDiv.style.background = 'rgba(231, 76, 60, 0.2)';
                    messageDiv.style.border = '1px solid #e74c3c';
                    messageDiv.style.color = '#e74c3c';
                    messageDiv.innerHTML = '<i class="fa-solid fa-times-circle"></i> ' + t('connectionError', 'Connection error!');
                }
            });
    });
});

// ===== GLOBAL EVENT LISTENERS =====
window.addEventListener('click', function (e) {
    if (e.target === document.getElementById('cancelModal')) closeCancelModal();
    if (e.target === document.getElementById('viewTicketModal')) closeViewTicketModal();
    if (e.target === document.getElementById('feedbackModal')) closeFeedbackModal();
    if (e.target === document.getElementById('seatChangeModal')) closeSeatChangeModal();
});

// Initialize star rating on page load
document.addEventListener('DOMContentLoaded', function () {
    updateStarRating(5);
});

// ===== SEAT CHANGE MODAL =====
function openSeatChangeModal(orderId) {
    const idEl = document.getElementById('seatChangeOrderId');
    const reasonEl = document.getElementById('seatChangeReason');
    const msgEl = document.getElementById('seatChangeMessage');
    const modal = document.getElementById('seatChangeModal');

    if (idEl) idEl.value = orderId;
    if (reasonEl) reasonEl.value = '';
    if (msgEl) msgEl.style.display = 'none';
    if (modal) modal.style.display = 'flex';
}

function closeSeatChangeModal() {
    const modal = document.getElementById('seatChangeModal');
    if (modal) modal.style.display = 'none';
}

// Submit seat change request
document.addEventListener('DOMContentLoaded', function () {
    const seatChangeForm = document.getElementById('seatChangeForm');
    if (!seatChangeForm) return;

    seatChangeForm.addEventListener('submit', function (e) {
        e.preventDefault();

        const formData = new FormData(this);
        const submitBtn = this.querySelector('button[type="submit"]');
        const messageDiv = document.getElementById('seatChangeMessage');

        if (submitBtn) {
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> ' + t('sending', 'Sending...');
        }

        const contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf('/', 1));

        fetch(contextPath + '/seat-change-request', {
            method: 'POST',
            body: new URLSearchParams(formData)
        })
            .then(response => response.json())
            .then(data => {
                if (submitBtn) {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = '<i class="fa-solid fa-paper-plane"></i> ' + t('sendRequest', 'Send request');
                }

                if (messageDiv) {
                    messageDiv.style.display = 'block';

                    if (data.success) {
                        messageDiv.style.background = 'rgba(46, 204, 113, 0.2)';
                        messageDiv.style.border = '1px solid #2ecc71';
                        messageDiv.style.color = '#2ecc71';
                        messageDiv.innerHTML = '<i class="fa-solid fa-check-circle"></i> ' + data.message;

                        setTimeout(() => {
                            closeSeatChangeModal();
                            location.reload();
                        }, 2000);
                    } else {
                        messageDiv.style.background = 'rgba(231, 76, 60, 0.2)';
                        messageDiv.style.border = '1px solid #e74c3c';
                        messageDiv.style.color = '#e74c3c';
                        messageDiv.innerHTML = '<i class="fa-solid fa-times-circle"></i> ' + data.message;
                    }
                }
            })
            .catch(() => {
                if (submitBtn) {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = '<i class="fa-solid fa-paper-plane"></i> ' + t('sendRequest', 'Send request');
                }

                if (messageDiv) {
                    messageDiv.style.display = 'block';
                    messageDiv.style.background = 'rgba(231, 76, 60, 0.2)';
                    messageDiv.style.border = '1px solid #e74c3c';
                    messageDiv.style.color = '#e74c3c';
                    messageDiv.innerHTML = '<i class="fa-solid fa-times-circle"></i> ' + t('connectionError', 'Connection error!');
                }
            });
    });
});

console.log('✅ my-ticket.js loaded (i18n enabled)');
