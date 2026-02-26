/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */

// ===== ADMIN EVENT FORM JAVASCRIPT =====

// Preview image when uploading
function previewImage(input, previewId) {
    const preview = document.getElementById(previewId);

    if (input.files && input.files[0]) {
        const reader = new FileReader();

        reader.onload = function (e) {
            preview.innerHTML = `<img src="${e.target.result}" alt="Preview" />`;
        };

        reader.readAsDataURL(input.files[0]);
    } else {
        preview.innerHTML = '';
    }
}

// Validate form before submit
function validateForm() {
    const eventName = document.querySelector('input[name="eventName"]').value.trim();
    const eventType = document.querySelector('select[name="eventType"]').value;
    const eventDate = document.querySelector('input[name="eventDate"]').value;
    const venue = document.querySelector('input[name="venue"]').value.trim();
    const maxAttendees = parseInt(document.querySelector('input[name="maxAttendees"]').value);
    const price = parseFloat(document.querySelector('input[name="price"]').value);

    // Validate event name
    if (!eventName || eventName.length < 5) {
        alert('Event name must be at least 5 characters long!');
        return false;
    }

    // Validate event type
    if (!eventType) {
        alert('Please select an event type!');
        return false;
    }

    // Validate event date
    if (!eventDate) {
        alert('Please select the event date!');
        return false;
    }

    // Ensure the event date is not in the past
    const selectedDate = new Date(eventDate);
    const now = new Date();
    if (selectedDate < now) {
        const confirm = window.confirm('The event date has already passed. Do you want to continue?');
        if (!confirm) return false;
    }

    // Validate venue
    if (!venue) {
        alert('Please enter the venue!');
        return false;
    }

    // Validate max attendees
    if (isNaN(maxAttendees) || maxAttendees < 1) {
        alert('Max attendees must be greater than 0!');
        return false;
    }

    // Validate ticket price
    if (isNaN(price) || price < 0) {
        alert('Invalid ticket price!');
        return false;
    }

    // Validate end date
    const endDate = document.querySelector('input[name="endDate"]').value;
    if (endDate) {
        const endDateTime = new Date(endDate);
        if (endDateTime <= selectedDate) {
            alert('End date must be after the start date!');
            return false;
        }
    }

    // Validate registration deadline
    const regDeadline = document.querySelector('input[name="registrationDeadline"]').value;
    if (regDeadline) {
        const deadlineDate = new Date(regDeadline);
        if (deadlineDate >= selectedDate) {
            alert('Registration deadline must be before the event date!');
            return false;
        }
    }

    return true;
}

// Auto-set default values
document.addEventListener('DOMContentLoaded', function () {
    // If this is a new form (no eventId), set defaults
    const isNewForm = !document.querySelector('input[name="eventId"]');

    if (isNewForm) {
        // Default event date: 7 days from now
        const eventDateInput = document.querySelector('input[name="eventDate"]');
        if (eventDateInput && !eventDateInput.value) {
            const futureDate = new Date();
            futureDate.setDate(futureDate.getDate() + 7);
            eventDateInput.value = formatDateTime(futureDate);
        }

        // Default status: "Upcoming"
        const statusSelect = document.querySelector('select[name="status"]');
        if (statusSelect && !statusSelect.value) {
            statusSelect.value = 'Upcoming';
        }

        // Default: "Allow registration" checked
        const allowRegCheckbox = document.querySelector('input[name="allowRegistration"]');
        if (allowRegCheckbox && !allowRegCheckbox.hasAttribute('checked')) {
            allowRegCheckbox.checked = true;
        }
    }
});

// Format datetime for datetime-local input
function formatDateTime(date) {
    const year = date.getFullYear();
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const hours = String(date.getHours()).padStart(2, '0');
    const minutes = String(date.getMinutes()).padStart(2, '0');
    return `${year}-${month}-${day}T${hours}:${minutes}`;
}

// Auto-calculate endDate based on eventDate (default +2 hours)
document.addEventListener('DOMContentLoaded', function () {
    const eventDateInput = document.querySelector('input[name="eventDate"]');
    const endDateInput = document.querySelector('input[name="endDate"]');

    if (eventDateInput && endDateInput) {
        eventDateInput.addEventListener('change', function () {
            if (this.value && !endDateInput.value) {
                const startDate = new Date(this.value);
                startDate.setHours(startDate.getHours() + 2); // +2 hours
                endDateInput.value = formatDateTime(startDate);
            }
        });
    }
});

// Format price input (round) on blur
document.addEventListener('DOMContentLoaded', function () {
    const priceInput = document.querySelector('input[name="price"]');

    if (priceInput) {
        priceInput.addEventListener('blur', function () {
            const value = parseFloat(this.value);
            if (!isNaN(value)) {
                this.value = Math.round(value);
            }
        });
    }
});

// Confirm before leaving the page if there are changes
let formChanged = false;

document.addEventListener('DOMContentLoaded', function () {
    const formInputs = document.querySelectorAll('.event-form input, .event-form select, .event-form textarea');

    formInputs.forEach(input => {
        input.addEventListener('change', function () {
            formChanged = true;
        });
    });

    window.addEventListener('beforeunload', function (e) {
        if (formChanged) {
            e.preventDefault();
            e.returnValue = '';
            return '';
        }
    });

    // Reset flag when submitting the form
    document.querySelector('.event-form').addEventListener('submit', function () {
        formChanged = false;
    });
});
