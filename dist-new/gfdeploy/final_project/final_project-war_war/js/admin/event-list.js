/**
 * EVENT LIST JAVASCRIPT
 * File: js/admin/event-list.js
 */

// ===== GLOBAL VARIABLES =====
let deleteModal = null;

// ===== INIT =====
document.addEventListener('DOMContentLoaded', function() {
    // Initialize delete modal
    const deleteModalEl = document.getElementById('deleteEventModal');
    if (deleteModalEl) {
        deleteModal = new bootstrap.Modal(deleteModalEl);
    }
    
    console.log('✅ Event List JS initialized');
});

// ===== DELETE EVENT MODAL =====
function openDeleteEventModal(deleteUrl, eventName) {
    const nameEl = document.getElementById('delEventName');
    const confirmBtn = document.getElementById('deleteEventConfirmBtn');
    
    if (nameEl) nameEl.textContent = eventName || '';
    if (confirmBtn) confirmBtn.setAttribute('href', deleteUrl || '#');
    
    if (deleteModal) {
        deleteModal.show();
    }
}