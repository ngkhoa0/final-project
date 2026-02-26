/**
 * PROMOTIONS LIST JAVASCRIPT WITH PAGINATION
 * File: js/admin/promotions-list.js
 */

// ===== GLOBAL VARIABLES =====
let usageModal = null;
let deleteModal = null;
let currentPage = 1;
let itemsPerPage = 7; // ✅ Items per page
let allUsageData = []; // ✅ Store all usage data

// ===== INIT =====
document.addEventListener('DOMContentLoaded', function() {
    // Initialize modals
    const usageModalEl = document.getElementById('usageModal');
    if (usageModalEl) {
        usageModal = new bootstrap.Modal(usageModalEl);
    }
    
    const deleteModalEl = document.getElementById('deletePromotionModal');
    if (deleteModalEl) {
        deleteModal = new bootstrap.Modal(deleteModalEl);
    }
    
    console.log('✅ Promotions List JS initialized');
});

// ===== DELETE PROMOTION MODAL =====
function openDeletePromotionModal(deleteUrl, code, name) {
    const codeEl = document.getElementById('delPromoCode');
    const nameEl = document.getElementById('delPromoName');
    const confirmBtn = document.getElementById('deletePromotionConfirmBtn');
    
    if (codeEl) codeEl.textContent = code || '';
    if (nameEl) nameEl.textContent = name || '';
    if (confirmBtn) confirmBtn.setAttribute('href', deleteUrl || '#');
    
    if (deleteModal) {
        deleteModal.show();
    }
}

// ===== USAGE MODAL =====
function openUsageModal(promotionId, code, name) {
    if (!usageModal) {
        console.error('❌ Usage modal not initialized');
        return;
    }
    
    // Reset UI
    document.getElementById('usagePromoCode').textContent = code;
    document.getElementById('usagePromoName').textContent = name;
    document.getElementById('usageLoading').classList.remove('d-none');
    document.getElementById('usageError').classList.add('d-none');
    document.getElementById('usageContent').classList.add('d-none');
    
    // Reset pagination
    currentPage = 1;
    allUsageData = [];
    
    // Show modal
    usageModal.show();
    
    // Fetch data
    const url = window.APP_CONTEXT_PATH + '/admin/promotions?action=usage&id=' + promotionId;
    
    console.log('📡 Fetching usage data from:', url);
    
    fetch(url)
        .then(response => {
            console.log('📥 Response status:', response.status);
            if (!response.ok) {
                throw new Error('HTTP error! status: ' + response.status);
            }
            return response.json();
        })
        .then(data => {
            console.log('✅ Data received:', data);
            displayUsageData(data);
        })
        .catch(error => {
            console.error('❌ Fetch error:', error);
            showUsageError('Unable to load data: ' + error.message);
        });
}

// ===== DISPLAY USAGE DATA WITH PAGINATION =====
function displayUsageData(data) {
    document.getElementById('usageLoading').classList.add('d-none');
    
    if (!data.success) {
        showUsageError(data.error || 'Unknown error');
        return;
    }
    
    document.getElementById('usageContent').classList.remove('d-none');
    document.getElementById('usageTotalCount').textContent = data.total || 0;
    
    const emptyDiv = document.getElementById('usageEmpty');
    
    if (!data.usages || data.usages.length === 0) {
        document.getElementById('usageTableBody').innerHTML = '';
        emptyDiv.classList.remove('d-none');
        document.getElementById('usagePagination').classList.add('d-none');
        console.log('ℹ️ No usage data');
        return;
    }
    
    emptyDiv.classList.add('d-none');
    
    // ✅ Store all data
    allUsageData = data.usages;
    
    // ✅ Render first page
    renderPage(1);
    
    // ✅ Render pagination controls
    renderPagination();
}

// ===== RENDER PAGE =====
function renderPage(page) {
    currentPage = page;
    
    const tbody = document.getElementById('usageTableBody');
    const startIndex = (page - 1) * itemsPerPage;
    const endIndex = startIndex + itemsPerPage;
    const pageData = allUsageData.slice(startIndex, endIndex);
    
    let html = '';
    pageData.forEach((item, idx) => {
        const globalIndex = startIndex + idx + 1; // ✅ Global index
        const statusClass = getStatusClass(item.status);
        const statusText = getStatusText(item.status);
        
        html += '<tr>';
        html += '<td class="text-center fw-bold">' + globalIndex + '</td>';
        html += '<td class="fw-bold">' + escapeHtml(item.userName) + '</td>';
        html += '<td><small>' + escapeHtml(item.userEmail) + '</small></td>';
        html += '<td class="text-center"><span class="badge bg-primary">#' + item.orderId + '</span></td>';
        html += '<td><small>' + escapeHtml(item.createdAt) + '</small></td>';
        html += '<td class="text-danger fw-bold">' + formatCurrency(item.discountAmount) + '</td>';
        html += '<td class="text-success fw-bold">' + formatCurrency(item.finalAmount) + '</td>';
        html += '<td><span class="badge bg-' + statusClass + '">' + statusText + '</span></td>';
        html += '</tr>';
    });
    
    tbody.innerHTML = html;
    console.log('✅ Page', page, 'rendered with', pageData.length, 'rows');
}

// ===== RENDER PAGINATION =====
function renderPagination() {
    const totalPages = Math.ceil(allUsageData.length / itemsPerPage);
    const paginationDiv = document.getElementById('usagePagination');
    
    if (totalPages <= 1) {
        paginationDiv.classList.add('d-none');
        return;
    }
    
    paginationDiv.classList.remove('d-none');
    
    let html = '<nav><ul class="pagination pagination-sm justify-content-center mb-0">';
    
    // ✅ Previous button
    html += '<li class="page-item ' + (currentPage === 1 ? 'disabled' : '') + '">';
    html += '<a class="page-link" href="#" onclick="changePage(' + (currentPage - 1) + '); return false;">';
    html += '<i class="fa-solid fa-chevron-left"></i></a></li>';
    
    // ✅ Page numbers
    for (let i = 1; i <= totalPages; i++) {
        // Show: first, last, current, and 2 pages around current
        if (i === 1 || i === totalPages || (i >= currentPage - 1 && i <= currentPage + 1)) {
            html += '<li class="page-item ' + (i === currentPage ? 'active' : '') + '">';
            html += '<a class="page-link" href="#" onclick="changePage(' + i + '); return false;">' + i + '</a></li>';
        } else if (i === currentPage - 2 || i === currentPage + 2) {
            html += '<li class="page-item disabled"><span class="page-link">...</span></li>';
        }
    }
    
    // ✅ Next button
    html += '<li class="page-item ' + (currentPage === totalPages ? 'disabled' : '') + '">';
    html += '<a class="page-link" href="#" onclick="changePage(' + (currentPage + 1) + '); return false;">';
    html += '<i class="fa-solid fa-chevron-right"></i></a></li>';
    
    html += '</ul></nav>';
    
    paginationDiv.innerHTML = html;
}

// ===== CHANGE PAGE =====
function changePage(page) {
    const totalPages = Math.ceil(allUsageData.length / itemsPerPage);
    
    if (page < 1 || page > totalPages) {
        return;
    }
    
    renderPage(page);
    renderPagination();
    
    // ✅ Scroll to top of table
    document.getElementById('usageTableBody').scrollIntoView({
        behavior: 'smooth',
        block: 'start'
    });
}

// ===== SHOW ERROR =====
function showUsageError(message) {
    document.getElementById('usageLoading').classList.add('d-none');
    document.getElementById('usageError').classList.remove('d-none');
    document.getElementById('usageErrorText').textContent = message;
}

// ===== HELPER FUNCTIONS =====
function getStatusClass(status) {
    if (status.includes('CANCELLED')) {
        return 'danger';
    }
    switch (status) {
        case 'CONFIRMED': return 'success';
        default: return 'warning';
    }
}

function getStatusText(status) {
    if (status.includes('CANCELLED')) {
        return status; // Keep original text from server
    }
    switch (status) {
        case 'CONFIRMED': return 'Confirmed';
        default: return 'Pending';
    }
}

function escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}

function formatCurrency(value) {
    const num = parseFloat(value) || 0;
    return new Intl.NumberFormat('vi-VN', {
        style: 'currency',
        currency: 'VND'
    }).format(num);
}
