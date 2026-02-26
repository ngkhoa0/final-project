<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Show</title>

        <!-- Bootstrap 5 -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Font Awesome 6 -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <style>
            :root{
                --bg:#0b1220;
                --panel:#0f1b33;
                --muted:#8ea0c4;
                --line:rgba(255,255,255,.08);
            }
            body{
                background:
                    radial-gradient(1200px 700px at 20% -10%, rgba(79,70,229,.28), transparent 55%),
                    radial-gradient(900px 500px at 80% 0%, rgba(6,182,212,.22), transparent 60%),
                    linear-gradient(180deg, var(--bg), #070b14);
                min-height:100vh;
                color:#e6ecff;
                font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, "Noto Sans", "Helvetica Neue", sans-serif;
            }

            .admin-wrap{ display:flex; min-height:100vh; }
            .sidebar{
                width: 270px;
                background: rgba(15,27,51,.86);
                border-right: 1px solid var(--line);
                backdrop-filter: blur(10px);
                padding: 18px 14px;
                position: sticky;
                top:0;
                height:100vh;
            }
            .brand{
                display:flex;
                align-items:center;
                gap:10px;
                padding:10px 12px;
                border-radius:14px;
                background: rgba(255,255,255,.06);
                border: 1px solid var(--line);
            }
            .brand .logo{
                width: 38px; height: 38px; border-radius: 12px;
                display:grid; place-items:center;
                background: linear-gradient(135deg, rgba(79,70,229,.9), rgba(6,182,212,.9));
                box-shadow: 0 14px 35px rgba(0,0,0,.35);
            }
            .brand .title{ line-height: 1.1; font-weight: 800; letter-spacing: .2px; }
            .brand small{ color: var(--muted); font-weight: 600; }

            .content{ flex:1; padding: 22px 22px 28px; }

            .topbar{
                display:flex; gap:12px; align-items:center; justify-content:space-between;
                padding: 14px 16px;
                border-radius: 18px;
                background: rgba(255,255,255,.06);
                border: 1px solid var(--line);
                backdrop-filter: blur(10px);
                box-shadow: 0 18px 55px rgba(0,0,0,.35);
            }
            .page-h{ display:flex; gap:12px; align-items:center; }
            .page-h h1{ font-size: 18px; margin:0; font-weight: 900; letter-spacing:.2px; }
            .page-h .crumb{ color: var(--muted); font-weight: 600; font-size: 12px; }

            .card-form{
                margin-top: 14px;
                border-radius: 18px;
                overflow: hidden;
                background: rgba(255,255,255,.96);
                box-shadow: 0 22px 70px rgba(0,0,0,.35);
            }
            .card-form .card-header{
                background: #0f1b33;
                color: #e8efff;
                border: none;
                padding: 14px 16px;
                font-weight: 900;
                letter-spacing: .2px;
            }

            .req{ color:#ef4444; font-weight:900; }

            .multi-select-dropdown{ position: relative; display: inline-block; width: 100%; }
            .dd-header{
                border: 1px solid #d1d5db; background: #fff;
                padding: 10px 12px; border-radius: 12px;
                cursor: pointer; user-select: none;
                display:flex; align-items:center; justify-content:space-between; gap:10px;
            }
            .dd-header .text{
                color:#111827; font-weight:700;
                overflow:hidden; text-overflow:ellipsis; white-space:nowrap;
            }
            .dd-list{
                position: absolute;
                top: calc(100% + 6px);
                left: 0; right: 0;
                border: 1px solid #e5e7eb;
                background: #fff;
                max-height: 220px;
                overflow-y: auto;
                display: none;
                z-index: 999;
                border-radius: 14px;
                box-shadow: 0 18px 45px rgba(0,0,0,.18);
                padding: 6px 0;
            }
            .dd-list label{
                display:block;
                padding: 8px 12px;
                margin:0;
                cursor:pointer;
                color:#111827;
            }
            .dd-list label:hover{ background: #f3f4f6; }

            .form-control, .form-select{ border-radius: 12px; }

            .poster-preview{
                border-radius: 16px;
                overflow:hidden;
                border: 1px solid rgba(0,0,0,.12);
                box-shadow: 0 14px 35px rgba(0,0,0,.18);
                background:#fff;
                max-width: 280px;
            }
            .poster-preview img{ width:100%; display:block; object-fit:cover; }
            .poster-meta{
                padding: 10px 12px;
                color:#111827;
                font-weight:800;
                font-size: 13px;
                border-top: 1px solid rgba(0,0,0,.08);
            }

            @media (max-width: 992px){
                .sidebar{ display:none; }
            }
        </style>
    </head>

    <body>
        <div class="admin-wrap">

            <aside class="sidebar">
                <div class="brand">
                    <div class="logo"><i class="fa-solid fa-masks-theater"></i></div>
                    <div>
                        <div class="title">Theater Admin</div>
                        <small>Update show</small>
                    </div>
                </div>
                <hr style="border-color: var(--line);">
            </aside>

            <main class="content">

                <div class="topbar">
                    <div class="page-h">
                        <div class="d-none d-md-grid"
                             style="place-items:center; width:44px; height:44px; border-radius:16px;
                             background:rgba(255,255,255,.08); border:1px solid var(--line);">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </div>
                        <div>
                            <h1>Update Show</h1>
                            <div class="crumb">Admin / Show Management / Edit</div>
                        </div>
                    </div>
                </div>

                <c:if test="${not empty globalMessage}">
                    <div class="alert alert-danger mt-3 mb-0 d-flex align-items-center gap-2">
                        <i class="fa-solid fa-circle-xmark"></i>
                        <div>${globalMessage}</div>
                    </div>
                </c:if>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger mt-3 mb-0 d-flex align-items-center gap-2">
                        <i class="fa-solid fa-triangle-exclamation"></i>
                        <div>${error}</div>
                    </div>
                </c:if>

                <div id="clientError" class="alert alert-danger mt-3 mb-0 d-none"></div>

                <div id="clientErrors" class="alert alert-danger mt-3 mb-0" style="display:none;">
                    <strong><i class="fa-solid fa-triangle-exclamation"></i> Please check:</strong>
                    <ul id="clientErrorsList" class="mt-2 mb-0"></ul>
                </div>

                <div class="card-form mt-3">
                    <div class="card-header">
                        <i class="fa-solid fa-pen-to-square"></i> Edit show information
                    </div>

                    <div class="p-4 text-dark">
                        <form method="post"
                              action="${pageContext.request.contextPath}/admin/show/edit"
                              enctype="multipart/form-data"
                              onsubmit="return validateShowForm();" novalidate>

                            <input type="hidden" name="showID" value="${show.showID}" />

                            <div class="row g-3">
                                <div class="col-lg-6">
                                    <label class="form-label fw-bold">
                                        Show name <span class="req">*</span>
                                    </label>
                                    <input type="text"
                                           name="showName"
                                           class="form-control"
                                           value="${not empty param.showName ? param.showName : show.showName}"
                                           required/>
                                </div>

                                <div class="col-lg-3">
                                    <label class="form-label fw-bold">
                                        Duration (minutes) <span class="req">*</span>
                                    </label>
                                    <input type="number"
                                           name="durationMinutes"
                                           min="1"
                                           class="form-control"
                                           value="${not empty param.durationMinutes ? param.durationMinutes : show.durationMinutes}"
                                           required/>
                                </div>

                                <!-- Status (keep disable rules) -->
                                <div class="col-lg-3">
                                    <label class="form-label fw-bold">
                                        Status <span class="req">*</span>
                                    </label>

                                    <c:set var="stVal" value="${not empty statusValue ? statusValue : show.status}" />
                                    <c:set var="curSt" value="${not empty currentShowStatus ? currentShowStatus : show.status}" />
                                    <c:set var="canCancel" value="${canCancel}" />

                                    <select name="status" class="form-select" required>
                                        <option value="" <c:if test="${empty stVal}">selected</c:if>>-- Select status --</option>

                                        <option value="Ongoing"
                                                <c:if test="${stVal eq 'Ongoing'}">selected</c:if>
                                                <c:if test="${curSt eq 'Upcoming'}">disabled</c:if>>
                                            ONGOING
                                        </option>

                                        <option value="Upcoming"
                                                <c:if test="${stVal eq 'Upcoming'}">selected</c:if>
                                                <c:if test="${curSt eq 'Ongoing'}">disabled</c:if>>
                                            UPCOMING
                                        </option>

                                        <option value="Cancelled"
                                                <c:if test="${stVal eq 'Cancelled'}">selected</c:if>
                                                <c:if test="${(curSt ne 'Cancelled') and (not canCancel)}">disabled</c:if>>
                                            CANCELLED
                                        </option>
                                    </select>

                                    <c:if test="${(curSt ne 'Cancelled') and (not canCancel)}">
                                        <div class="form-text text-danger mt-1">
                                            <i class="fa-solid fa-circle-info"></i>
                                            You can only switch to CANCELLED after all schedules have finished.
                                        </div>
                                    </c:if>
                                </div>

                                <div class="col-12">
                                    <label class="form-label fw-bold">
                                        Description <span class="req">*</span>
                                    </label>
                                    <textarea name="description"
                                              rows="5"
                                              class="form-control"
                                              required>${not empty param.description ? param.description : show.description}</textarea>
                                </div>

                                <!-- Director -->
                                <div class="col-lg-6">
                                    <label class="form-label fw-bold">
                                        Director <span class="req">*</span>
                                    </label>

                                    <div class="multi-select-dropdown" id="directorContainerAdd">
                                        <div id="directorDropdownHeaderAdd"
                                             class="dd-header"
                                             onclick="toggleDropdown('directorDropdownListAdd')">
                                            <span id="directorSelectedTextAdd" class="text">Select director...</span>
                                            <span><i class="fa-solid fa-chevron-down"></i></span>
                                        </div>

                                        <div id="directorDropdownListAdd" class="dd-list">
                                            <c:forEach var="d" items="${directors}">
                                                <c:set var="directorChecked" value="false"/>

                                                <c:if test="${not empty param.directorId}">
                                                    <c:if test="${param.directorId == d.artistID}">
                                                        <c:set var="directorChecked" value="true"/>
                                                    </c:if>
                                                </c:if>

                                                <c:if test="${empty param.directorId and not empty selectedDirectorId}">
                                                    <c:if test="${selectedDirectorId == d.artistID}">
                                                        <c:set var="directorChecked" value="true"/>
                                                    </c:if>
                                                </c:if>

                                                <c:set var="roleD" value="${not empty d.role ? fn:toLowerCase(d.role) : ''}" />
                                                <label>
                                                    <input type="radio"
                                                           name="directorId"
                                                           value="${d.artistID}"
                                                           data-director-name="${d.name}"
                                                           <c:if test="${directorChecked}">checked</c:if>
                                                           onchange="updateDirectorSelectedText('directorDropdownListAdd', 'directorSelectedTextAdd')">
                                                    ${d.name}
                                                    <c:if test="${not empty d.role}">
                                                        - <c:choose>
                                                            <c:when test="${fn:contains(roleD,'đạo diễn') or fn:contains(roleD,'director')}">Director</c:when>
                                                            <c:otherwise>Actor</c:otherwise>
                                                        </c:choose>
                                                    </c:if>
                                                </label>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </div>

                                <!-- Artists -->
                                <div class="col-lg-6">
                                    <label class="form-label fw-bold">
                                        Cast <span class="req">*</span>
                                    </label>

                                    <div class="multi-select-dropdown" id="artistContainerAdd">
                                        <div id="artistDropdownHeaderAdd"
                                             class="dd-header"
                                             onclick="toggleDropdown('artistDropdownListAdd')">
                                            <span id="artistSelectedTextAdd" class="text">Select artists...</span>
                                            <span><i class="fa-solid fa-chevron-down"></i></span>
                                        </div>

                                        <div id="artistDropdownListAdd" class="dd-list">
                                            <c:forEach var="a" items="${artists}">
                                                <c:set var="checked" value="false"/>

                                                <c:if test="${not empty paramValues.artistIds}">
                                                    <c:forEach var="aid" items="${paramValues.artistIds}">
                                                        <c:if test="${aid == a.artistID}">
                                                            <c:set var="checked" value="true"/>
                                                        </c:if>
                                                    </c:forEach>
                                                </c:if>

                                                <c:if test="${empty paramValues.artistIds and not empty selectedArtistIds}">
                                                    <c:forEach var="aidDb" items="${selectedArtistIds}">
                                                        <c:if test="${aidDb == a.artistID}">
                                                            <c:set var="checked" value="true"/>
                                                        </c:if>
                                                    </c:forEach>
                                                </c:if>

                                                <c:set var="roleA" value="${not empty a.role ? fn:toLowerCase(a.role) : ''}" />
                                                <label>
                                                    <input type="checkbox"
                                                           name="artistIds"
                                                           value="${a.artistID}"
                                                           data-artist-name="${a.name}"
                                                           <c:if test="${checked}">checked</c:if>
                                                           onchange="updateArtistSelectedText('artistDropdownListAdd', 'artistSelectedTextAdd')">
                                                    ${a.name}
                                                    <c:if test="${not empty a.role}">
                                                        - <c:choose>
                                                            <c:when test="${fn:contains(roleA,'đạo diễn') or fn:contains(roleA,'director')}">Director</c:when>
                                                            <c:otherwise>Actor</c:otherwise>
                                                        </c:choose>
                                                    </c:if>
                                                </label>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </div>

                                <!-- Current poster -->
                                <div class="col-lg-6">
                                    <label class="form-label fw-bold">Current poster</label><br/>

                                    <c:if test="${not empty show.showImage}">
                                        <div class="poster-preview">
                                            <img src="${pageContext.request.contextPath}/${show.showImage}" alt="Poster">
                                            <div class="poster-meta">
                                                <i class="fa-regular fa-image"></i> ${show.showImage}
                                            </div>
                                        </div>
                                    </c:if>
                                </div>

                                <!-- Select new poster + Preview + Upload modal button -->
                                <div class="col-lg-6">
                                    <label class="form-label fw-bold">
                                        Select image from folder <span class="req">*</span>
                                    </label>

                                    <c:set var="currentImage"
                                           value="${not empty param.showImageDropdown ? param.showImageDropdown : show.showImage}" />

                                    <select name="showImageDropdown" class="form-select" id="showImageDropdownSelect" required>
                                        <option value="">Select an image</option>

                                        <c:forEach var="img" items="${imageFiles}">
                                            <option value="${img}"
                                                    <c:if test="${img eq currentImage}">selected</c:if>>
                                                ${img}
                                            </option>
                                        </c:forEach>
                                    </select>

                                    <div class="form-text">
                                        <i class="fa-solid fa-circle-info"></i> Select a new image to replace the current poster.
                                    </div>

                                    <!-- ✅ Upload theo chuẩn modal -->
                                    <div class="d-flex gap-2 mt-2">
                                        <button type="button"
                                                class="btn btn-outline-primary fw-bold"
                                                style="border-radius:14px;"
                                                id="btnAddShowImageDevice">
                                            <i class="fa-solid fa-upload"></i> Add image device
                                        </button>
                                    </div>

                                    <div class="mt-3">
                                        <label class="form-label fw-bold">New poster preview</label>

                                        <div class="poster-preview" id="imgPreviewBox" style="display:none;">
                                            <img id="imgPreview" src="" alt="Preview">
                                            <div class="poster-meta" id="imgPreviewText"></div>
                                        </div>

                                        <div class="text-secondary" id="imgPreviewHint">
                                            <i class="fa-solid fa-circle-info"></i> Select an image to preview.
                                        </div>
                                    </div>
                                </div>

                                <div class="col-12 d-flex gap-2 mt-2">
                                    <button type="submit" class="btn btn-success fw-bold" style="border-radius:14px;">
                                        <i class="fa-solid fa-floppy-disk"></i> Update
                                    </button>

                                    <a href="${pageContext.request.contextPath}/admin/show"
                                       class="btn btn-outline-dark fw-bold" style="border-radius:14px;">
                                        <i class="fa-solid fa-ban"></i> Cancel
                                    </a>
                                </div>
                            </div>

                        </form>
                    </div>
                </div>

            </main>
        </div>

        <!-- ✅ Upload Modal (chuẩn như Add Show) -->
        <div class="modal fade" id="uploadShowImageModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius:18px; overflow:hidden;">
                    <div class="modal-header" style="background:#0f1b33; color:#e8efff;">
                        <h5 class="modal-title fw-bold mb-0">
                            <i class="fa-regular fa-image"></i> Upload show image
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                                aria-label="Close"></button>
                    </div>

                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Choose image from device</label>
                            <input type="file" class="form-control" id="uploadShowImageInput"
                                   accept="image/png,image/jpeg,image/jpg,image/gif,image/webp">
                            <div class="form-text">
                                Allowed: png, jpg, jpeg, gif, webp (Max 10MB).
                            </div>
                        </div>

                        <div class="alert alert-danger d-none" id="uploadShowImageErr"></div>
                        <div class="alert alert-success d-none" id="uploadShowImageOk"></div>
                    </div>

                    <div class="modal-footer">
                        <button class="btn btn-outline-dark fw-bold" style="border-radius:14px;" data-bs-dismiss="modal">
                            Cancel
                        </button>
                        <button class="btn btn-primary fw-bold" style="border-radius:14px;" id="btnUploadShowImageSubmit">
                            <i class="fa-solid fa-cloud-arrow-up"></i> Upload
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

        <script>
            function toggleDropdown(listId) {
                var list = document.getElementById(listId);
                if (!list) return;
                list.style.display = (list.style.display === "block") ? "none" : "block";
            }

            function updateDirectorSelectedText(listId, textId) {
                var list = document.getElementById(listId);
                var textSpan = document.getElementById(textId);
                if (!list || !textSpan) return;

                var checked = list.querySelector("input[name='directorId']:checked");
                textSpan.textContent = checked ? checked.getAttribute("data-director-name") : "Select director...";
            }

            function updateArtistSelectedText(listId, textId) {
                var list = document.getElementById(listId);
                var textSpan = document.getElementById(textId);
                if (!list || !textSpan) return;

                var selected = [];
                var checkedBoxes = list.querySelectorAll("input[type='checkbox'][name='artistIds']:checked");
                checkedBoxes.forEach(function (cb) {
                    selected.push(cb.getAttribute("data-artist-name"));
                });

                textSpan.textContent = (selected.length > 0) ? selected.join(", ") : "Select artists...";
            }

            window.addEventListener("load", function () {
                updateDirectorSelectedText('directorDropdownListAdd', 'directorSelectedTextAdd');
                updateArtistSelectedText('artistDropdownListAdd', 'artistSelectedTextAdd');
            });

            document.addEventListener("click", function (e) {
                var dContainer = document.getElementById("directorContainerAdd");
                var dList = document.getElementById("directorDropdownListAdd");
                if (dContainer && dList && !dContainer.contains(e.target)) dList.style.display = "none";

                var aContainer = document.getElementById("artistContainerAdd");
                var aList = document.getElementById("artistDropdownListAdd");
                if (aContainer && aList && !aContainer.contains(e.target)) aList.style.display = "none";
            });
        </script>

        <script>
            // ===== preview dropdown image (giữ nguyên kiểu cũ) =====
            (function () {
                const select = document.getElementById('showImageDropdownSelect');
                const box = document.getElementById('imgPreviewBox');
                const img = document.getElementById('imgPreview');
                const text = document.getElementById('imgPreviewText');
                const hint = document.getElementById('imgPreviewHint');

                if (!select || !box || !img || !text || !hint) return;

                function normalizePath(p) {
                    p = (p || '').trim();
                    if (!p) return '';
                    if (p.startsWith('/')) p = p.substring(1);
                    return p;
                }

                function updatePreview() {
                    const file = normalizePath(select.value);

                    if (!file) {
                        box.style.display = 'none';
                        hint.style.display = '';
                        img.src = '';
                        text.textContent = '';
                        return;
                    }

                    const url = '${pageContext.request.contextPath}/' + file;

                    img.onload = function () {
                        hint.style.display = 'none';
                        box.style.display = '';
                    };

                    img.onerror = function () {
                        box.style.display = 'none';
                        hint.style.display = '';
                        img.src = '';
                        text.textContent = '';
                    };

                    img.src = url;
                    text.textContent = 'New poster: ' + file;
                }

                select.addEventListener('change', updatePreview);
                updatePreview();

                // expose for upload flow
                window.__updatePreviewShowEdit = updatePreview;
            })();
        </script>

        <script>
            // ===== upload from device -> save into assets/images/show via ShowManagementServlet (chuẩn modal) =====
            (function () {
                const btnOpen = document.getElementById('btnAddShowImageDevice');
                const modalEl = document.getElementById('uploadShowImageModal');
                const input = document.getElementById('uploadShowImageInput');
                const btnUpload = document.getElementById('btnUploadShowImageSubmit');
                const errBox = document.getElementById('uploadShowImageErr');
                const okBox = document.getElementById('uploadShowImageOk');
                const select = document.getElementById('showImageDropdownSelect');

                if (!btnOpen || !modalEl || !input || !btnUpload || !select) return;

                const modal = new bootstrap.Modal(modalEl);

                function showErr(msg){
                    errBox.textContent = msg || 'Upload failed';
                    errBox.classList.remove('d-none');
                    okBox.classList.add('d-none');
                    okBox.textContent = '';
                }

                function showOk(msg){
                    okBox.textContent = msg || 'Upload success';
                    okBox.classList.remove('d-none');
                    errBox.classList.add('d-none');
                    errBox.textContent = '';
                }

                btnOpen.addEventListener('click', () => {
                    input.value = '';
                    errBox.classList.add('d-none');
                    okBox.classList.add('d-none');
                    modal.show();
                });

                btnUpload.addEventListener('click', async () => {
                    errBox.classList.add('d-none');
                    okBox.classList.add('d-none');

                    const file = input.files && input.files[0];
                    if (!file) return showErr('Please choose an image file.');

                    const allowed = ['image/png','image/jpeg','image/jpg','image/gif','image/webp'];
                    if (!allowed.includes(file.type)) return showErr('Invalid file type.');
                    if (file.size > 10 * 1024 * 1024) return showErr('File too large (max 10MB).');

                    btnUpload.disabled = true;
                    btnUpload.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Uploading...';

                    try{
                        const fd = new FormData();
                        fd.append('image', file);

                        const resp = await fetch('${pageContext.request.contextPath}/admin/show/upload-image', {
                            method: 'POST',
                            body: fd
                        });

                        const data = await resp.json().catch(() => null);
                        if (!resp.ok || !data || !data.ok) {
                            return showErr((data && data.message) ? data.message : 'Upload failed.');
                        }

                        const relPath = data.path; // assets/images/show/xxx.png

                        // Add to dropdown if not exists
                        let opt = Array.from(select.options).find(o => o.value === relPath);
                        if (!opt) {
                            opt = document.createElement('option');
                            opt.value = relPath;
                            opt.textContent = relPath;
                            select.appendChild(opt);
                        }

                        select.value = relPath;
                        select.dispatchEvent(new Event('change'));

                        showOk('Uploaded: ' + relPath);

                        setTimeout(() => modal.hide(), 500);

                    } catch(e){
                        showErr('Upload error: ' + (e && e.message ? e.message : e));
                    } finally {
                        btnUpload.disabled = false;
                        btnUpload.innerHTML = '<i class="fa-solid fa-cloud-arrow-up"></i> Upload';
                    }
                });
            })();
        </script>

    </body>
</html>
