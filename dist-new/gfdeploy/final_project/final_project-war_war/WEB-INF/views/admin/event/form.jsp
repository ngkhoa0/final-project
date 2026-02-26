<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>${empty event ? 'Add' : 'Edit'} Event | Admin</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/event-form.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <!-- SweetAlert2 CSS -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">

        <style>
            .error-text {
                color: #dc3545;
                font-size: 0.875rem;
                margin-top: 0.25rem;
                display: block;
                font-weight: 600;
            }

            .form-control.is-invalid,
            .form-select.is-invalid,
            input.is-invalid,
            select.is-invalid,
            textarea.is-invalid {
                border-color: #dc3545 !important;
                background-color: #fff5f5;
            }

            .required {
                color: #dc3545;
            }
        </style>
    </head>
    <body>
        <div class="admin-container">
            <!-- Header -->
            <div class="page-header">
                <div class="header-left">
                    <a href="${pageContext.request.contextPath}/admin/events" class="btn-back">
                        <i class="fas fa-arrow-left"></i> Back
                    </a>
                    <h1>
                        <i class="fas fa-calendar-plus"></i>
                        ${empty event ? 'Add a new event' : 'Edit event'}
                    </h1>
                </div>
            </div>

            <!-- Form -->
            <form method="post"
                  action="${pageContext.request.contextPath}/admin/events"
                  enctype="multipart/form-data"
                  class="event-form"
                  id="eventForm">

                <input type="hidden" name="action" value="${empty event ? 'create' : 'update'}" />
                <c:if test="${not empty event}">
                    <input type="hidden" name="eventId" value="${event.eventID}" />
                </c:if>

                <div class="form-grid">
                    <!-- Basic information -->
                    <div class="form-section">
                        <h2><i class="fas fa-info-circle"></i> Basic information</h2>

                        <div class="form-group">
                            <label>Event name <span class="required">*</span></label>
                            <input type="text"
                                   name="eventName"
                                   id="eventName"
                                   value="${event.eventName}"
                                   placeholder="E.g.: Meet & Greet with Artist Hoai Linh" />
                            <span class="error-text" id="error-eventName"></span>
                        </div>

                        <div class="form-group">
                            <label>Description</label>
                            <textarea name="description"
                                      id="description"
                                      rows="4"
                                      placeholder="Detailed description of the event...">${event.description}</textarea>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Event type <span class="required">*</span></label>
                                <select name="eventType" id="eventType">
                                    <option value="">-- Select type --</option>
                                    <option value="MeetAndGreet" ${event.eventType == 'MeetAndGreet' ? 'selected' : ''}>
                                        Meet &amp; Greet
                                    </option>
                                    <option value="Workshop" ${event.eventType == 'Workshop' ? 'selected' : ''}>
                                        Workshop
                                    </option>
                                    <option value="FanMeeting" ${event.eventType == 'FanMeeting' ? 'selected' : ''}>
                                        Fan Meeting
                                    </option>
                                    <option value="TalkShow" ${event.eventType == 'TalkShow' ? 'selected' : ''}>
                                        Talk Show
                                    </option>
                                </select>
                                <span class="error-text" id="error-eventType"></span>
                            </div>

                            <div class="form-group">
                                <label>Status <span class="required">*</span></label>
                                <select name="status" id="status">
                                    <option value="Upcoming" ${event.status == 'Upcoming' ? 'selected' : ''}>
                                        Upcoming
                                    </option>
                                    <option value="Ongoing" ${event.status == 'Ongoing' ? 'selected' : ''}>
                                        Ongoing
                                    </option>
                                    <option value="Completed" ${event.status == 'Completed' ? 'selected' : ''}>
                                        Completed
                                    </option>
                                    <option value="Cancelled" ${event.status == 'Cancelled' ? 'selected' : ''}>
                                        Cancelled
                                    </option>
                                </select>
                            </div>
                        </div>
                    </div>

                    <!-- Time & Location -->
                    <div class="form-section">
                        <h2><i class="fas fa-map-marker-alt"></i> Time &amp; Location</h2>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Start date <span class="required">*</span></label>
                                <input type="datetime-local"
                                       name="eventDate"
                                       id="eventDate"
                                       value="<fmt:formatDate value='${event.eventDate}' pattern='yyyy-MM-dd\'T\'HH:mm'/>" />
                                <span class="error-text" id="error-eventDate"></span>
                            </div>

                            <div class="form-group">
                                <label>End date</label>
                                <input type="datetime-local"
                                       name="endDate"
                                       id="endDate"
                                       value="<fmt:formatDate value='${event.endDate}' pattern='yyyy-MM-dd\'T\'HH:mm'/>" />
                                <span class="error-text" id="error-endDate"></span>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Venue <span class="required">*</span></label>
                            <input type="text"
                                   name="venue"
                                   id="venue"
                                   value="${event.venue}"
                                   placeholder="E.g.: City Theater" />
                            <span class="error-text" id="error-venue"></span>
                        </div>

                        <div class="form-group">
                            <label>Full address</label>
                            <input type="text"
                                   name="address"
                                   value="${event.address}"
                                   placeholder="E.g.: 123 Nguyen Hue, District 1, Ho Chi Minh City" />
                        </div>
                    </div>

                    <!-- Artists & Organizer -->
                    <div class="form-section">
                        <h2><i class="fas fa-users"></i> Artists &amp; Organizer</h2>

                        <div class="form-group">
                            <label>Participating artists</label>
                            <input type="text"
                                   name="artistNames"
                                   value="${event.artistNames}"
                                   placeholder="E.g.: Hoai Linh, Tran Thanh" />
                            <small>Enter artist names separated by commas</small>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Hosted by</label>
                                <input type="text"
                                       name="hostedBy"
                                       value="${event.hostedBy}"
                                       placeholder="E.g.: City Theater" />
                            </div>

                            <div class="form-group">
                                <label>Contact info</label>
                                <input type="text"
                                       name="contactInfo"
                                       value="${event.contactInfo}"
                                       placeholder="E.g.: 0901234567" />
                            </div>
                        </div>
                    </div>

                    <!-- Tickets & Registration -->
                    <div class="form-section">
                        <h2><i class="fas fa-ticket-alt"></i> Tickets &amp; Registration</h2>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Max attendees <span class="required">*</span></label>
                                <input type="number"
                                       name="maxAttendees"
                                       id="maxAttendees"
                                       value="${event.maxAttendees}"
                                       min="1"
                                       placeholder="100" />
                                <span class="error-text" id="error-maxAttendees"></span>
                            </div>

                            <div class="form-group">
                                <label>Ticket price (VND) <span class="required">*</span></label>
                                <input type="number"
                                       name="price"
                                       id="price"
                                       value="${event.price}"
                                       min="0"
                                       step="1000"
                                       placeholder="0 = Free" />
                                <span class="error-text" id="error-price"></span>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Registration deadline</label>
                            <input type="datetime-local"
                                   name="registrationDeadline"
                                   id="registrationDeadline"
                                   value="<fmt:formatDate value='${event.registrationDeadline}' pattern='yyyy-MM-dd\'T\'HH:mm'/>" />
                            <span class="error-text" id="error-registrationDeadline"></span>
                        </div>

                        <div class="form-group">
                            <label>Participation requirements</label>
                            <textarea name="requirements"
                                      rows="3"
                                      placeholder="E.g.: Bring ID card, dress code...">${event.requirements}</textarea>
                        </div>
                    </div>

                    <!-- Images -->
                    <div class="form-section">
                        <h2><i class="fas fa-image"></i> Images</h2>

                        <!-- THUMBNAIL -->
                        <div class="form-group">
                            <label>Thumbnail <span class="required">*</span></label>
                            <select name="thumbnailSelect"
                                    id="thumbnailSelect"
                                    onchange="previewSelectedImage(this, 'thumbPreview')">
                                <option value="">-- Select an image from folder --</option>
                                <c:forEach var="img" items="${imageList}">
                                    <option value="${img}"
                                            ${fn:endsWith(event.thumbnailUrl, img) ? 'selected' : ''}>
                                        ${img}
                                    </option>
                                </c:forEach>
                            </select>
                            <span class="error-text" id="error-thumbnailSelect"></span>

                            <div id="thumbPreview" class="preview-box">
                                <c:if test="${not empty event.thumbnailUrl}">
                                    <img src="${pageContext.request.contextPath}/${event.thumbnailUrl}"
                                         alt="Thumbnail">
                                </c:if>
                            </div>
                            <small>📁 Select an image from the dropdown to preview</small>
                        </div>

                        <!-- BANNER -->
                        <div class="form-group">
                            <label>Banner</label>
                            <select name="bannerSelect"
                                    onchange="previewSelectedImage(this, 'bannerPreview')">
                                <option value="">-- Select an image from folder --</option>
                                <c:forEach var="img" items="${imageList}">
                                    <option value="${img}"
                                            ${fn:endsWith(event.bannerUrl, img) ? 'selected' : ''}>
                                        ${img}
                                    </option>
                                </c:forEach>
                            </select>

                            <div id="bannerPreview" class="preview-box">
                                <c:if test="${not empty event.bannerUrl}">
                                    <img src="${pageContext.request.contextPath}/${event.bannerUrl}"
                                         alt="Banner">
                                </c:if>
                            </div>
                            <small>📁 Select an image from the dropdown to preview</small>
                        </div>
                    </div>

                    <!-- Options -->
                    <div class="form-section">
                        <h2><i class="fas fa-cog"></i> Options</h2>

                        <div class="form-group-checkbox">
                            <label>
                                <input type="checkbox"
                                       name="isPublished"
                                       ${event.isPublished ? 'checked' : ''} />
                                <span>Publish event (show on User pages)</span>
                            </label>
                        </div>

                        <div class="form-group-checkbox">
                            <label>
                                <input type="checkbox"
                                       name="allowRegistration"
                                       ${empty event || event.allowRegistration ? 'checked' : ''} />
                                <span>Allow registrations</span>
                            </label>
                        </div>
                    </div>
                </div>

                <!-- Form Actions -->
                <div class="form-actions">
                    <a href="${pageContext.request.contextPath}/admin/events" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> ${empty event ? 'Create event' : 'Update'}
                    </button>
                </div>
            </form>
        </div>

        <!-- SweetAlert2 JS -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

        <script>
        function previewSelectedImage(selectElement, previewId) {
            const preview = document.getElementById(previewId);
            const fileName = selectElement.value;

            preview.innerHTML = "";

            if (fileName) {
                const img = document.createElement("img");
                img.src = "${pageContext.request.contextPath}/assets/images/events/" + fileName;
                img.style.maxWidth = "100%";
                img.style.maxHeight = "200px";
                img.style.borderRadius = "8px";
                img.style.objectFit = "cover";
                preview.appendChild(img);
            }
        }

        // Clear all error messages and invalid classes
        function clearAllErrors() {
            document.querySelectorAll('.error-text').forEach(el => {
                el.textContent = '';
            });
            document.querySelectorAll('.is-invalid').forEach(el => {
                el.classList.remove('is-invalid');
            });
        }

        // Show error for a specific field
        function showError(fieldId, message) {
            const field = document.getElementById(fieldId);
            const errorSpan = document.getElementById('error-' + fieldId);

            if (field) {
                field.classList.add('is-invalid');
            }

            if (errorSpan) {
                errorSpan.textContent = message;
            }
        }

        // Validate form
        document.getElementById('eventForm').addEventListener('submit', function(e) {
            e.preventDefault();

            clearAllErrors();

            const form = e.target;
            const errors = [];
            let firstErrorField = null;

            // Validate event name
            const eventName = form.eventName.value.trim();
            if (!eventName) {
                errors.push({ field: 'eventName', message: 'Event name cannot be empty' });
                if (!firstErrorField) firstErrorField = 'eventName';
            }

            // Validate event type
            const eventType = form.eventType.value;
            if (!eventType) {
                errors.push({ field: 'eventType', message: 'Please select an event type' });
                if (!firstErrorField) firstErrorField = 'eventType';
            }

            // Validate start date
            const eventDate = form.eventDate.value;
            const now = new Date();

            if (!eventDate) {
                errors.push({ field: 'eventDate', message: 'Please select a start date' });
                if (!firstErrorField) firstErrorField = 'eventDate';
            } else {
                const startDate = new Date(eventDate);

                // Check date is not in the past (except when editing)
                const isEdit = ${not empty event ? 'true' : 'false'};
                if (!isEdit && startDate < now) {
                    errors.push({ field: 'eventDate', message: 'Start date cannot be in the past' });
                    if (!firstErrorField) firstErrorField = 'eventDate';
                }

                // Check not too far in the future (> 2 years)
                const twoYearsLater = new Date();
                twoYearsLater.setFullYear(twoYearsLater.getFullYear() + 2);
                if (startDate > twoYearsLater) {
                    errors.push({ field: 'eventDate', message: 'Start date cannot be more than 2 years in the future' });
                    if (!firstErrorField) firstErrorField = 'eventDate';
                }
            }

            // Validate end date (if provided)
            const endDate = form.endDate.value;
            if (endDate && eventDate) {
                const start = new Date(eventDate);
                const end = new Date(endDate);

                if (end <= start) {
                    errors.push({ field: 'endDate', message: 'End date must be at least 1 hour after the start date' });
                    if (!firstErrorField) firstErrorField = 'endDate';
                }

                // Check duration not longer than 30 days
                const diffDays = (end - start) / (1000 * 60 * 60 * 24);
                if (diffDays > 30) {
                    errors.push({ field: 'endDate', message: 'Event cannot last longer than 30 days' });
                    if (!firstErrorField) firstErrorField = 'endDate';
                }
            }

            // Validate registration deadline (if provided)
            const registrationDeadline = form.registrationDeadline.value;
            if (registrationDeadline && eventDate) {
                const deadline = new Date(registrationDeadline);
                const start = new Date(eventDate);

                if (deadline >= start) {
                    errors.push({ field: 'registrationDeadline', message: 'Registration deadline must be before the event start date' });
                    if (!firstErrorField) firstErrorField = 'registrationDeadline';
                }
            }

            // Validate venue
            const venue = form.venue.value.trim();
            if (!venue) {
                errors.push({ field: 'venue', message: 'Venue cannot be empty' });
                if (!firstErrorField) firstErrorField = 'venue';
            }

            // Validate max attendees
            const maxAttendees = form.maxAttendees.value;
            if (!maxAttendees || maxAttendees < 1) {
                errors.push({ field: 'maxAttendees', message: 'Max attendees must be greater than 0' });
                if (!firstErrorField) firstErrorField = 'maxAttendees';
            } else if (maxAttendees > 100000) {
                errors.push({ field: 'maxAttendees', message: 'Max attendees cannot exceed 100,000' });
                if (!firstErrorField) firstErrorField = 'maxAttendees';
            }

            // Validate ticket price
            const price = form.price.value;
            if (price === '' || price < 0) {
                errors.push({ field: 'price', message: 'Please enter a valid ticket price (≥ 0 VND)' });
                if (!firstErrorField) firstErrorField = 'price';
            } else if (parseFloat(price) > 100000000) {
                errors.push({ field: 'price', message: 'Ticket price cannot exceed 100 million VND' });
                if (!firstErrorField) firstErrorField = 'price';
            }

            // Validate thumbnail
            const thumbnail = form.thumbnailSelect.value;
            if (!thumbnail) {
                errors.push({ field: 'thumbnailSelect', message: 'Please select a thumbnail image' });
                if (!firstErrorField) firstErrorField = 'thumbnailSelect';
            }

            // If there are errors, show inline
            if (errors.length > 0) {
                errors.forEach(err => {
                    showError(err.field, err.message);
                });

                // Scroll to the first error field
                if (firstErrorField) {
                    const firstField = document.getElementById(firstErrorField);
                    if (firstField) {
                        firstField.focus();
                        setTimeout(() => {
                            firstField.scrollIntoView({ behavior: 'smooth', block: 'center' });
                        }, 100);
                    }
                }

                return false;
            }

            // Show loading and submit
            Swal.fire({
                title: '${empty event ? "Creating event..." : "Updating..."}',
                html: 'Please wait...',
                allowOutsideClick: false,
                allowEscapeKey: false,
                didOpen: () => {
                    Swal.showLoading();
                }
            });

            form.submit();
        });

        // Clear error when user starts editing
        document.querySelectorAll('input, select, textarea').forEach(field => {
            field.addEventListener('input', function() {
                this.classList.remove('is-invalid');
                const errorSpan = document.getElementById('error-' + this.id);
                if (errorSpan) {
                    errorSpan.textContent = '';
                }
            });

            // For select, also clear error on change
            field.addEventListener('change', function() {
                this.classList.remove('is-invalid');
                const errorSpan = document.getElementById('error-' + this.id);
                if (errorSpan) {
                    errorSpan.textContent = '';
                }
            });
        });

        // Show server messages (if any)
        window.addEventListener('DOMContentLoaded', function() {
            const urlParams = new URLSearchParams(window.location.search);
            const success = urlParams.get('success');
            const error = urlParams.get('error');

            if (success) {
                Swal.fire({
                    icon: 'success',
                    title: 'Success!',
                    text: decodeURIComponent(success),
                    confirmButtonColor: '#28a745'
                });
            }

            if (error) {
                Swal.fire({
                    icon: 'error',
                    title: 'Error!',
                    text: decodeURIComponent(error),
                    confirmButtonColor: '#d33'
                });
            }
        });
        </script>
    </body>
</html>
