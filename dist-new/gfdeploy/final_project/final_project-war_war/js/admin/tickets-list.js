/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
// ========================================
// Ticket List Management - JavaScript
// ========================================

// Delete Modal Logic
let deleteTicketIdGlobal = null;
const deleteModalEl = document.getElementById('deleteModal');
let deleteModal = null;

if (deleteModalEl) {
    deleteModal = new bootstrap.Modal(deleteModalEl);
}

function confirmDelete(ticketId, qrCode) {
    deleteTicketIdGlobal = ticketId;
    document.getElementById('deleteTicketId').textContent = '#' + ticketId;
    document.getElementById('deleteQrCode').textContent = qrCode;
    deleteModal.show();
}

const confirmDeleteBtn = document.getElementById('confirmDeleteBtn');
if (confirmDeleteBtn) {
    confirmDeleteBtn.addEventListener('click', function() {
        if (deleteTicketIdGlobal) {
            const contextPath = document.querySelector('form').action.split('/admin')[0];
            window.location.href = contextPath + '/admin/tickets?action=delete&id=' + deleteTicketIdGlobal;
        }
    });
}

// ========================================
// Quick Search - Auto Submit
// ========================================
const quickSearchInput = document.querySelector('.quick-search-input');
let searchTimeout = null;

if (quickSearchInput) {
    quickSearchInput.addEventListener('input', function() {
        clearTimeout(searchTimeout);
        
        searchTimeout = setTimeout(() => {
            const value = this.value.trim();
            
            // Chỉ tự động submit nếu gõ >= 3 ký tự
            if (value.length >= 3 || value.length === 0) {
                document.getElementById('quickSearchForm').submit();
            }
        }, 800); // Đợi 800ms sau khi user ngừng gõ
    });
    
    // Submit ngay khi nhấn Enter
    quickSearchInput.addEventListener('keypress', function(e) {
        if (e.key === 'Enter') {
            e.preventDefault();
            clearTimeout(searchTimeout);
            document.getElementById('quickSearchForm').submit();
        }
    });
}

// Clear Quick Search
function clearQuickSearch() {
    const contextPath = document.querySelector('form').action.split('/admin')[0];
    window.location.href = contextPath + '/admin/tickets';
}

// ========================================
// Toggle Advanced Filters
// ========================================
function toggleAdvancedFilters() {
    const filtersDiv = document.getElementById('advancedFilters');
    const icon = document.getElementById('toggleIcon');
    const text = document.getElementById('toggleText');
    
    if (filtersDiv.style.display === 'none') {
        filtersDiv.style.display = 'block';
        icon.classList.remove('fa-chevron-down');
        icon.classList.add('fa-chevron-up');
        text.textContent = 'Hide';
        
        // Lưu trạng thái
        localStorage.setItem('advancedFiltersOpen', 'true');
    } else {
        filtersDiv.style.display = 'none';
        icon.classList.remove('fa-chevron-up');
        icon.classList.add('fa-chevron-down');
        text.textContent = 'Show';
        
        localStorage.setItem('advancedFiltersOpen', 'false');
    }
}

// Khôi phục trạng thái filter từ localStorage
document.addEventListener('DOMContentLoaded', function() {
    const filtersOpen = localStorage.getItem('advancedFiltersOpen');
    
    if (filtersOpen === 'true') {
        toggleAdvancedFilters();
    }
    
    // Nếu có search params, tự động mở filters
    const urlParams = new URLSearchParams(window.location.search);
    const hasAdvancedParams = urlParams.has('showId') || 
                               urlParams.has('status') || 
                               urlParams.has('qrCode') || 
                               urlParams.has('customerName') || 
                               urlParams.has('fromDate') || 
                               urlParams.has('toDate');
    
    if (hasAdvancedParams && filtersOpen !== 'true') {
        toggleAdvancedFilters();
    }
});

// ========================================
// Auto-dismiss alerts after 5 seconds
// ========================================
document.addEventListener('DOMContentLoaded', function() {
    const alerts = document.querySelectorAll('.alert-dismissible');
    
    alerts.forEach(alert => {
        setTimeout(() => {
            const bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        }, 5000);
    });
});

// ========================================
// Highlight search terms in table
// ========================================
function highlightSearchTerms() {
    const urlParams = new URLSearchParams(window.location.search);
    const searchTerm = urlParams.get('q');
    
    if (searchTerm && searchTerm.trim().length > 0) {
        const tableBody = document.querySelector('table tbody');
        if (!tableBody) return;
        
        const cells = tableBody.querySelectorAll('td');
        const searchLower = searchTerm.toLowerCase();
        
        cells.forEach(cell => {
            const text = cell.textContent;
            if (text.toLowerCase().includes(searchLower)) {
                // Tìm vị trí của search term
                const regex = new RegExp(`(${searchTerm})`, 'gi');
                const highlightedText = text.replace(regex, '<mark style="background: #fef08a; padding: 2px 4px; border-radius: 4px; font-weight: 700;">$1</mark>');
                
                // Chỉ highlight trong text nodes, không ảnh hưởng HTML
                if (!cell.querySelector('button') && !cell.querySelector('a')) {
                    cell.innerHTML = highlightedText;
                }
            }
        });
    }
}

// Apply highlight sau khi page load
document.addEventListener('DOMContentLoaded', highlightSearchTerms);

// ========================================
// Show dropdown: Enhanced search
// ========================================
const showSelect = document.querySelector('select[name="showId"]');

if (showSelect) {
    showSelect.addEventListener('change', function() {
        if (this.value && this.value !== 'ALL') {
            // Tự động focus vào status select để tiếp tục filter
            const statusSelect = document.querySelector('select[name="status"]');
            if (statusSelect) {
                statusSelect.focus();
            }
        }
    });
}

// ========================================
// Keyboard shortcuts
// ========================================
document.addEventListener('keydown', function(e) {
    // Ctrl/Cmd + K: Focus quick search
    if ((e.ctrlKey || e.metaKey) && e.key === 'k') {
        e.preventDefault();
        quickSearchInput?.focus();
    }
    
    // Ctrl/Cmd + F: Toggle advanced filters
    if ((e.ctrlKey || e.metaKey) && e.key === 'f') {
        e.preventDefault();
        toggleAdvancedFilters();
    }
    
    // ESC: Clear search
    if (e.key === 'Escape' && document.activeElement === quickSearchInput) {
        if (quickSearchInput.value) {
            clearQuickSearch();
        }
    }
});

// ========================================
// Loading indicator for searches
// ========================================
const forms = document.querySelectorAll('form');

forms.forEach(form => {
    form.addEventListener('submit', function() {
        const submitBtn = this.querySelector('button[type="submit"]');
        
        if (submitBtn) {
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Đang tìm...';
        }
    });
});

// ========================================
// Table row click to view details
// ========================================
document.addEventListener('DOMContentLoaded', function() {
    const tableRows = document.querySelectorAll('table tbody tr');
    
    tableRows.forEach(row => {
        // Không áp dụng cho empty state row
        if (row.querySelector('.empty')) return;
        
        row.style.cursor = 'pointer';
        
        row.addEventListener('click', function(e) {
            // Không trigger nếu click vào button/link
            if (e.target.closest('button') || e.target.closest('a')) return;
            
            // Tìm button "Xem chi tiết" và click
            const viewBtn = this.querySelector('button[data-bs-toggle="modal"]');
            if (viewBtn) {
                viewBtn.click();
            }
        });
    });
});

console.log('✅ Ticket List JS loaded successfully!');

