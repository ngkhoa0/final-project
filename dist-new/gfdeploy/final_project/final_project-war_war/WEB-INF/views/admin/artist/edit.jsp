<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Edit Artist</title>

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
                width: 38px;
                height: 38px;
                border-radius: 12px;
                display:grid;
                place-items:center;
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

            .multi-select-dropdown{
                position: relative;
                display: inline-block;
                width: 100%;
            }
            .dd-header{
                border: 1px solid #d1d5db;
                background: #fff;
                padding: 10px 12px;
                border-radius: 12px;
                cursor: pointer;
                user-select: none;
                display:flex;
                align-items:center;
                justify-content:space-between;
                gap:10px;
            }
            .dd-header .text{
                color:#111827;
                font-weight:700;
                overflow:hidden;
                text-overflow:ellipsis;
                white-space:nowrap;
            }
            .dd-list{
                position: absolute;
                top: calc(100% + 6px);
                left: 0;
                right: 0;
                border: 1px solid #e5e7eb;
                background: #fff;
                max-height: 200px;
                overflow-y: auto;
                display: none;
                z-index: 999;
                border-radius: 14px;
                box-shadow: 0 18px 45px rgba(0,0,0,.18);
                padding: 6px 0;
            }
            .dd-list label{
                display:block;
                padding: 10px 12px;
                margin:0;
                cursor:pointer;
                color:#111827;
            }
            .dd-list label:hover{ background:#f3f4f6; }

            .form-control, .form-select{ border-radius: 12px; }

            .preview{
                border-radius: 16px;
                overflow:hidden;
                border: 1px solid rgba(0,0,0,.12);
                box-shadow: 0 14px 35px rgba(0,0,0,.18);
                background:#fff;
                max-width: 280px;
            }
            .preview img{ width:100%; display:block; object-fit:cover; }
            .preview .meta{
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
                        <small>Edit Artist</small>
                    </div>
                </div>

                <hr style="border-color: var(--line);">
            </aside>

            <main class="content">

                <div class="topbar">
                    <div class="page-h">
                        <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                            <i class="fa-solid fa-pen-to-square"></i>
                        </div>
                        <div>
                            <h1>Edit Artist</h1>
                            <div class="crumb">Admin / Artist Management / Edit</div>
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

                <c:if test="${artist != null}">
                    <div class="card-form mt-3">
                        <div class="card-header">
                            <i class="fa-solid fa-user-pen"></i> Update Artist Information
                        </div>

                        <div class="p-4 text-dark">
                            <form method="post" action="${pageContext.request.contextPath}/admin/artist/edit" novalidate>

                                <input type="hidden" name="artistID" value="${artist.artistID}"/>

                                <div class="row g-3">

                                    <div class="col-lg-6">
                                        <label class="form-label fw-bold">
                                            Artist Name <span class="req">*</span>
                                        </label>
                                        <input type="text"
                                               name="name"
                                               class="form-control"
                                               value="${not empty param.name ? param.name : artist.name}"
                                               required>
                                    </div>

                                    <div class="col-lg-6">
                                        <label class="form-label fw-bold">
                                            Role <span class="req">*</span>
                                        </label>

                                        <div class="multi-select-dropdown" id="roleContainerEdit">
                                            <div id="roleDropdownHeaderEdit"
                                                 class="dd-header"
                                                 onclick="toggleDropdown('roleDropdownListEdit')">
                                                <span id="roleSelectedTextEdit" class="text">Select a role...</span>
                                                <span><i class="fa-solid fa-chevron-down"></i></span>
                                            </div>

                                            <div id="roleDropdownListEdit" class="dd-list">
                                                <c:set var="valueRole" value="${not empty param.role ? param.role : artist.role}" />

                                                <label>
                                                    <input type="radio"
                                                           name="role"
                                                           value="Đạo diễn"
                                                           data-role-name="Director"
                                                           <c:if test="${valueRole eq 'Đạo diễn'}">checked</c:if>
                                                           onchange="updateRoleSelectedText('roleDropdownListEdit', 'roleSelectedTextEdit')">
                                                    <i class="fa-solid fa-video me-1 text-secondary"></i> Director
                                                </label>

                                                <label>
                                                    <input type="radio"
                                                           name="role"
                                                           value="Diễn viên"
                                                           data-role-name="Actor"
                                                           <c:if test="${valueRole eq 'Diễn viên'}">checked</c:if>
                                                           onchange="updateRoleSelectedText('roleDropdownListEdit', 'roleSelectedTextEdit')">
                                                    <i class="fa-solid fa-person-walking me-1 text-secondary"></i> Actor
                                                </label>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label fw-bold">
                                            Bio <span class="req">*</span>
                                        </label>
                                        <textarea name="bio"
                                                  rows="5"
                                                  class="form-control"
                                                  required>${not empty param.bio ? param.bio : artist.bio}</textarea>
                                    </div>

                                    <!-- Current image -->
                                    <div class="col-lg-6">
                                        <label class="form-label fw-bold">Current artist image</label><br/>

                                        <c:if test="${not empty artist.artistImage}">
                                            <div class="preview">
                                                <img src="${pageContext.request.contextPath}/${artist.artistImage}" alt="Artist Image">
                                                <div class="meta">
                                                    <i class="fa-regular fa-image"></i> ${artist.artistImage}
                                                </div>
                                            </div>
                                        </c:if>

                                        <c:if test="${empty artist.artistImage}">
                                            <div class="text-secondary">
                                                <i class="fa-solid fa-circle-info"></i> No current image.
                                            </div>
                                        </c:if>
                                    </div>

                                    <!-- Select from folder + upload modal button + preview -->
                                    <div class="col-lg-6">
                                        <label class="form-label fw-bold">
                                            Select image from folder <span class="req">*</span>
                                        </label>

                                        <c:set var="currentImage"
                                               value="${not empty param.artistImage ? param.artistImage : artist.artistImage}" />

                                        <select name="artistImage" class="form-select" id="artistImageSelect" required>
                                            <option value="">Select an artist image from folder</option>
                                            <c:forEach var="img" items="${imageFiles}">
                                                <option value="${img}"
                                                        <c:if test="${img eq currentImage}">selected</c:if>>
                                                    ${img}
                                                </option>
                                            </c:forEach>
                                        </select>

                                        <div class="form-text">
                                            <i class="fa-regular fa-image"></i> The image will appear in the list and the detail popup.
                                        </div>

                                        <!-- ✅ Upload theo chuẩn modal -->
                                        <div class="d-flex gap-2 mt-2">
                                            <button type="button"
                                                    class="btn btn-outline-primary fw-bold"
                                                    style="border-radius:14px;"
                                                    id="btnAddArtistImageDevice">
                                                <i class="fa-solid fa-upload"></i> Add image device
                                            </button>
                                        </div>

                                        <div class="mt-3">
                                            <label class="form-label fw-bold">Preview</label>

                                            <div class="preview" id="imgPreviewBox" style="display:none;">
                                                <img id="imgPreview" src="" alt="Preview">
                                                <div class="meta" id="imgPreviewText"></div>
                                            </div>

                                            <div class="text-secondary" id="imgPreviewHint">
                                                <i class="fa-solid fa-circle-info"></i> Select an image in the dropdown to preview.
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-12 d-flex gap-2 mt-2">
                                        <button type="submit" class="btn btn-warning fw-bold" style="border-radius:14px;">
                                            <i class="fa-solid fa-floppy-disk"></i> Update
                                        </button>
                                        <a href="${pageContext.request.contextPath}/admin/artist"
                                           class="btn btn-outline-dark fw-bold" style="border-radius:14px;">
                                            <i class="fa-solid fa-xmark"></i> Cancel
                                        </a>
                                    </div>

                                </div>
                            </form>
                        </div>
                    </div>
                </c:if>

                <c:if test="${artist == null}">
                    <div class="alert alert-warning mt-3">
                        <i class="fa-solid fa-circle-info"></i> Artist not found to edit.
                    </div>
                </c:if>

            </main>
        </div>

        <!-- ✅ Upload Modal (chuẩn như Add Show) -->
        <div class="modal fade" id="uploadArtistImageModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius:18px; overflow:hidden;">
                    <div class="modal-header" style="background:#0f1b33; color:#e8efff;">
                        <h5 class="modal-title fw-bold mb-0">
                            <i class="fa-regular fa-image"></i> Upload artist image
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                                aria-label="Close"></button>
                    </div>

                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Choose image from device</label>
                            <input type="file" class="form-control" id="uploadArtistImageInput"
                                   accept="image/png,image/jpeg,image/jpg,image/gif,image/webp">
                            <div class="form-text">
                                Allowed: png, jpg, jpeg, gif, webp (Max 10MB).
                            </div>
                        </div>

                        <div class="alert alert-danger d-none" id="uploadArtistImageErr"></div>
                        <div class="alert alert-success d-none" id="uploadArtistImageOk"></div>
                    </div>

                    <div class="modal-footer">
                        <button class="btn btn-outline-dark fw-bold" style="border-radius:14px;" data-bs-dismiss="modal">
                            Cancel
                        </button>
                        <button class="btn btn-primary fw-bold" style="border-radius:14px;" id="btnUploadArtistImageSubmit">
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
                list.style.display = (list.style.display === "none" || list.style.display === "") ? "block" : "none";
            }

            function updateRoleSelectedText(listId, textId) {
                var list = document.getElementById(listId);
                var textSpan = document.getElementById(textId);
                if (!list || !textSpan) return;

                var checked = list.querySelector("input[type='radio'][name='role']:checked");
                if (checked) textSpan.textContent = checked.getAttribute("data-role-name") || "Select a role...";
                else textSpan.textContent = "Select a role...";
            }

            window.addEventListener("load", function () {
                updateRoleSelectedText('roleDropdownListEdit', 'roleSelectedTextEdit');
            });

            document.addEventListener("click", function (e) {
                var container = document.getElementById("roleContainerEdit");
                var list = document.getElementById("roleDropdownListEdit");
                if (container && list && !container.contains(e.target)) list.style.display = "none";
            });
        </script>

        <script>
            // ===== preview dropdown image =====
            (function () {
                const select = document.getElementById('artistImageSelect');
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
                    text.textContent = file;
                }

                select.addEventListener('change', updatePreview);
                updatePreview();

                window.__updatePreviewArtistEdit = updatePreview;
            })();
        </script>

        <script>
            // ===== upload from device -> save into assets/images/artist via ArtistManagementServlet (chuẩn modal) =====
            (function () {
                const btnOpen = document.getElementById('btnAddArtistImageDevice');
                const modalEl = document.getElementById('uploadArtistImageModal');
                const input = document.getElementById('uploadArtistImageInput');
                const btnUpload = document.getElementById('btnUploadArtistImageSubmit');
                const errBox = document.getElementById('uploadArtistImageErr');
                const okBox = document.getElementById('uploadArtistImageOk');
                const select = document.getElementById('artistImageSelect');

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

                        const resp = await fetch('${pageContext.request.contextPath}/admin/artist/upload-image', {
                            method: 'POST',
                            body: fd
                        });

                        const data = await resp.json().catch(() => null);
                        if (!resp.ok || !data || !data.ok) {
                            return showErr((data && data.message) ? data.message : 'Upload failed.');
                        }

                        const relPath = data.path; // assets/images/artist/xxx.png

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
