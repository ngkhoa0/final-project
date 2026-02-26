/* checkout.js - Luxury Theater Payment Logic (i18n ready) */

const i18n = (window.I18N_CHECKOUT || {});
const t = (key, fallback = '') => (i18n[key] != null ? i18n[key] : fallback);

// Simple template replace: "Hello {name}"
const fmt = (template, params = {}) =>
    String(template || '').replace(/\{(\w+)\}/g, (_, k) => (params[k] != null ? params[k] : ''));

const finalTotalEl = document.getElementById('finalTotal');
const originalTotal = finalTotalEl
    ? parseFloat(finalTotalEl.textContent.replace(/[^\d]/g, ''))
    : 0;

let currentDiscount = 0;
let selectedBank = null;

// SweetAlert config
const swalLuxuryConfig = {
    background: '#1a1a1a',
    color: '#fff',
    backdrop: `rgba(0,0,0,0.8) left top no-repeat`,
    customClass: { popup: 'luxury-popup' }
};

// ==================== PAYMENT METHOD SWITCHING ====================
document.querySelectorAll('.payment-option').forEach(option => {
    option.addEventListener('click', function () {
        document.querySelectorAll('.payment-option').forEach(opt => opt.classList.remove('selected'));
        document.querySelectorAll('.payment-details').forEach(detail => detail.classList.remove('active'));

        this.classList.add('selected');
        const radio = this.querySelector('input[type="radio"]');
        if (radio) radio.checked = true;

        const method = this.getAttribute('data-method');
        const detailsDiv = document.getElementById(method + '-details');
        if (detailsDiv) detailsDiv.classList.add('active');
    });
});

// ==================== BANK SELECTION (VNPAY) ====================
document.querySelectorAll('.bank-item').forEach(bank => {
    bank.addEventListener('click', function () {
        document.querySelectorAll('.bank-item').forEach(b => b.classList.remove('selected'));
        this.classList.add('selected');
        selectedBank = this.getAttribute('data-bank');
        console.log('✅ Selected bank:', selectedBank);
    });
});

// ==================== QR CODE CLICK (MOMO & BANKING) ====================
document.querySelectorAll('.qr-wrapper').forEach(qr => {
    qr.addEventListener('click', function () {
        const details = this.closest('.payment-details');
        const method = details ? details.id.replace('-details', '').toUpperCase() : '';

        Swal.fire({
            ...swalLuxuryConfig,
            title: fmt(t('qrTitle', 'Scan {method}'), { method }),
            text: t('qrSuccessText', 'SCAN SUCCESSFUL!'),
            icon: 'success',
            showCancelButton: true,
            confirmButtonText: t('continuePay', 'CONTINUE'),
            cancelButtonText: t('cancel', 'CANCEL')
        }).then((result) => {
            if (result.isConfirmed) {
                const radio = document.querySelector(`input[value="${method}"]`);
                if (radio) radio.checked = true;
                const form = document.getElementById('checkoutForm');
                if (form) form.submit();
            }
        });
    });
});

// ==================== DISCOUNT CALCULATION ====================
function calculateDiscount() {
    const select = document.getElementById('promotionSelect');
    const messageDiv = document.getElementById('promotionMessage');
    if (!select) return;

    const selectedOption = select.options[select.selectedIndex];

    if (select.value === '0') {
        currentDiscount = 0;
        updateTotalDisplay(0);
        if (messageDiv) messageDiv.innerHTML = '';
        return;
    }

    const type = selectedOption.getAttribute('data-type');
    const value = parseFloat(selectedOption.getAttribute('data-value')) || 0;
    const minOrder = parseFloat(selectedOption.getAttribute('data-min')) || 0;
    const maxDiscount = parseFloat(selectedOption.getAttribute('data-max')) || 0;

    if (minOrder > 0 && originalTotal < minOrder) {
        if (messageDiv) {
            messageDiv.innerHTML =
                '<div class="promotion-error">' +
                fmt(t('minOrderMsg', 'Minimum order {amount} ₫'), { amount: formatNumber(minOrder) }) +
                '</div>';
        }
        select.value = '0';
        updateTotalDisplay(0);
        return;
    }

    if (type === 'PERCENT') {
        currentDiscount = originalTotal * (value / 100);
        if (maxDiscount > 0 && currentDiscount > maxDiscount) currentDiscount = maxDiscount;
    } else {
        currentDiscount = value;
        if (currentDiscount > originalTotal) currentDiscount = originalTotal;
    }

    updateTotalDisplay(currentDiscount);

    if (messageDiv) {
        messageDiv.innerHTML =
            '<div class="promotion-success">✓ ' +
            fmt(t('promoAppliedMsg', 'Promo applied! You save {amount} ₫'), { amount: formatNumber(currentDiscount) }) +
            '</div>';
    }
}

function updateTotalDisplay(discount) {
    currentDiscount = discount;
    const finalAmount = originalTotal - currentDiscount;

    const discountRow = document.getElementById('discountRow');
    if (discountRow) {
        if (discount > 0) {
            discountRow.style.display = 'flex';
            const discountValue = document.getElementById('discountValue');
            if (discountValue) discountValue.innerHTML = '- ' + formatNumber(discount) + ' <small>₫</small>';
        } else {
            discountRow.style.display = 'none';
        }
    }

    const finalTotal = document.getElementById('finalTotal');
    if (finalTotal) finalTotal.innerHTML = formatNumber(finalAmount) + ' <small>₫</small>';
}

function formatNumber(num) {
    return Math.round(num).toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
}

// ==================== FORM SUBMISSION ====================
document.getElementById('checkoutForm')?.addEventListener('submit', function (e) {
    e.preventDefault();
    const form = this;
    const paymentMethod = document.querySelector('input[name="paymentMethod"]:checked');

    if (!paymentMethod) {
        Swal.fire({
            ...swalLuxuryConfig,
            icon: 'warning',
            title: t('noticeTitle', 'NOTICE'),
            text: t('choosePaymentMethod', 'Please choose a payment method!'),
            confirmButtonText: t('understood', 'OK')
        });
        return;
    }

    const finalAmount = originalTotal - currentDiscount;
    const formattedAmount = formatNumber(finalAmount);
    const method = paymentMethod.value;

    // ✅ VNPAY
    if (method === 'VNPAY') {
        if (!selectedBank) {
            Swal.fire({
                ...swalLuxuryConfig,
                icon: 'warning',
                title: t('missingInfoTitle', 'MISSING INFO'),
                text: t('chooseBankToContinue', 'Please choose a bank to continue!'),
                confirmButtonText: t('ok', 'OK')
            });
            return;
        }

        // IMPORTANT: do NOT select inputs by placeholder (breaks i18n)
        const vnpayBox = document.getElementById('vnpay-details');
        const demoInputs = vnpayBox ? vnpayBox.querySelectorAll('.demo-input') : [];
        const cardNumber = demoInputs[0] ? demoInputs[0].value.trim() : '';
        const cardName = demoInputs[1] ? demoInputs[1].value.trim() : '';
        const otp = demoInputs[2] ? demoInputs[2].value.trim() : '';

        if (!cardNumber || !cardName || !otp) {
            Swal.fire({
                ...swalLuxuryConfig,
                icon: 'error',
                title: t('missingInfoTitle', 'MISSING INFO'),
                text: t('missingCardInfo', 'Please enter full card information (Demo)!'),
                confirmButtonText: t('back', 'BACK')
            });
            return;
        }

        // Processing effect
        const btn = document.querySelector('.btn-primary');
        const originalText = btn ? btn.textContent : '';
        if (btn) {
            btn.textContent = t('processing', '⏳ PROCESSING...');
            btn.disabled = true;
        }

        setTimeout(() => {
            Swal.fire({
                ...swalLuxuryConfig,
                title: t('confirmPaymentTitle', 'CONFIRM PAYMENT'),
                html: `
                    <div style="text-align:left;font-size:14px;line-height:1.8;color:#ddd;padding:10px;background:rgba(255,255,255,0.05);border-radius:8px;">
                        <p style="margin:5px 0;"><b>${t('bankLabel', 'Bank')}:</b> <span style="color:#DFBD69">${selectedBank}</span></p>
                        <p style="margin:5px 0;"><b>${t('cardNoLabel', 'Card No.')}:</b> ${cardNumber}</p>
                        <p style="margin:5px 0;"><b>${t('totalLabel', 'Total')}:</b> <span style="color:#4cd137;font-weight:bold;font-size:18px;">${formattedAmount} ₫</span></p>
                        <hr style="border-color:rgba(255,255,255,0.1);margin:10px 0;">
                    </div>
                `,
                icon: 'info',
                showCancelButton: true,
                confirmButtonText: t('confirmDebit', 'CONFIRM'),
                cancelButtonText: t('back', 'BACK')
            }).then((result) => {
                if (result.isConfirmed) {
                    form.submit();
                } else {
                    if (btn) {
                        btn.textContent = originalText;
                        btn.disabled = false;
                    }
                }
            });
        }, 1500);
        return;
    }

    // ✅ MOMO & BANKING
    Swal.fire({
        ...swalLuxuryConfig,
        title: t('confirmPaymentTitle', 'CONFIRM PAYMENT'),
        html: `
            <div style="font-size:15px;color:#ddd;">
                <p>${t('amountLabel', 'Amount')}: <b style="color:#DFBD69;font-size:20px;">${formattedAmount} ₫</b></p>
                <p>${t('methodLabel', 'Method')}: <b>${method}</b></p>
                <br>
            </div>
        `,
        icon: 'question',
        showCancelButton: true,
        confirmButtonText: t('complete', 'DONE'),
        cancelButtonText: t('cancel', 'CANCEL')
    }).then((result) => {
        if (result.isConfirmed) form.submit();
    });
});

// ==================== DEMO INPUT AUTO-FILL (i18n safe) ====================
document.querySelectorAll('#vnpay-details .demo-input').forEach((input, idx) => {
    input.addEventListener('focus', function () {
        if (this.value) return;

        if (idx === 0) this.value = t('demoCardNumber', '9704 1234 5678 9012');
        else if (idx === 1) this.value = t('demoCardName', 'NGUYEN VAN A');
        else if (idx === 2) this.value = t('demoOtp', '123456');
    });
});

console.log('✅ Checkout JS Loaded (i18n enabled)');
