<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Show Management - Artists</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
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
            display:flex; align-items:center; gap:10px;
            padding:10px 12px; border-radius:14px;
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

        .nav-group{ margin-top: 14px; }
        .nav-item{
            display:flex; align-items:center; gap:10px;
            padding: 10px 12px; border-radius: 12px;
            color:#dbe5ff; text-decoration:none;
            border: 1px solid transparent;
        }
        .nav-item:hover{ background: rgba(255,255,255,.06); border-color: var(--line); }
        .nav-item.active{ background: rgba(6,182,212,.16); border-color: rgba(6,182,212,.35); }
        .nav-item i{ width:20px; text-align:center; color:#bcd0ff; }

        .content{ flex:1; padding: 22px 22px 28px; }

        .topbar{
            display:flex; gap:12px; align-items:center; justify-content:space-between;
            padding: 14px 16px; border-radius: 18px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
            backdrop-filter: blur(10px);
            box-shadow: 0 18px 55px rgba(0,0,0,.35);
        }
        .page-h{ display:flex; gap:12px; align-items:center; }
        .page-h h1{ font-size: 18px; margin:0; font-weight: 900; letter-spacing:.2px; }
        .page-h .crumb{ color: var(--muted); font-weight: 600; font-size: 12px; }

        .panel{
            margin-top: 14px; padding: 14px; border-radius: 18px;
            background: rgba(255,255,255,.06);
            border: 1px solid var(--line);
            backdrop-filter: blur(10px);
        }

        .table-wrap{
            margin-top: 12px; border-radius: 18px; overflow: hidden;
            background: rgba(255,255,255,.96);
            box-shadow: 0 22px 70px rgba(0,0,0,.35);
        }
        table thead th{
            background: #0f1b33 !important;
            color: #e8efff !important;
            border: none !important;
            white-space: nowrap;
            font-size: 13px;
            letter-spacing: .2px;
        }
        table tbody td{
            color: #0b1220;
            vertical-align: middle;
        }

        .role-chip{
            display:inline-flex; align-items:center; gap:6px;
            padding: 6px 10px; border-radius: 999px;
            background: rgba(6,182,212,.10);
            border: 1px solid rgba(6,182,212,.22);
            color:#0b3b47;
            font-weight: 800;
            font-size: 12px;
        }

        .empty{ padding: 48px 16px; text-align:center; color:#6b7280; }

        .artist-link{
            cursor: pointer; color:#0f1b33; text-decoration: none; font-weight: 800;
        }
        .artist-link:hover{ text-decoration: underline; }

        .pagination .page-link{ border-radius: 12px !important; font-weight: 800; }
        .pagination .page-item.active .page-link{
            background:#0f1b33; border-color:#0f1b33;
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
                <small>Show Management - Artists</small>
            </div>
        </div>

        <div class="nav-group">
            <a class="nav-item active" href="${pageContext.request.contextPath}/admin/showArtist">
                <i class="fa-solid fa-people-group"></i> Artist Management
            </a>
        </div>

        <hr style="border-color: var(--line);">

        <div class="px-2">
            <div class="text-uppercase" style="font-size:12px; color:var(--muted); font-weight:900; letter-spacing:.3px;">
                Quick actions
            </div>
            <div class="mt-2 d-grid gap-2">
                <a class="btn btn-outline-light fw-bold" href="${pageContext.request.contextPath}/admin/show" style="border-radius:14px;">
                    <i class="fa-solid fa-arrow-left"></i> Back to Shows
                </a>
            </div>
        </div>
    </aside>

    <main class="content">

        <div class="topbar">
            <div class="page-h">
                <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                    <i class="fa-solid fa-people-group"></i>
                </div>
                <div>
                    <h1>List of Artists Participating in Shows</h1>
                    <div class="crumb">Admin / ShowArtist Management</div>
                </div>
            </div>
        </div>

        <c:if test="${not empty param.success}">
            <div class="alert alert-success mt-3 mb-0 d-flex align-items-center gap-2">
                <i class="fa-solid fa-circle-check"></i>
                <div>${param.success}</div>
            </div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert alert-danger mt-3 mb-0 d-flex align-items-center gap-2">
                <i class="fa-solid fa-triangle-exclamation"></i>
                <div>${param.error}</div>
            </div>
        </c:if>

        <!-- SEARCH (server-side) -->
        <div class="panel">
            <form method="get" action="${pageContext.request.contextPath}/admin/showArtist" class="row g-2 align-items-center">
                <div class="col-lg-8">
                    <div class="input-group">
                        <span class="input-group-text bg-white"><i class="fa-solid fa-magnifying-glass"></i></span>
                        <input type="text"
                               name="q"
                               value="${q}"
                               class="form-control"
                               placeholder="Search by artist name (filter by name only)...">
                        <a class="btn btn-outline-light fw-bold"
                           href="${pageContext.request.contextPath}/admin/showArtist"
                           style="min-width:100px;">
                            <i class="fa-solid fa-xmark"></i> Clear
                        </a>
                    </div>
                    <div class="form-text text-white-50 mt-2">
                        <i class="fa-solid fa-circle-info"></i> Filter by <b>artist name</b> only.
                    </div>
                </div>
                <div class="col-lg-4 text-lg-end">
                    <div class="fw-bold text-white-50">
                        Page: <span class="text-white">${page}</span> / <span class="text-white">${totalPages}</span>
                    </div>
                </div>

                <input type="hidden" name="page" value="1"/>
            </form>
        </div>

        <!-- TABLE -->
        <div class="table-wrap">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                    <tr>
                        <th>Show</th>
                        <th>Artist</th>
                        <th>Role</th>
                        <th style="width:160px;">Action</th>
                    </tr>
                    </thead>

                    <tbody>
                    <c:choose>
                        <c:when test="${empty groups}">
                            <tr>
                                <td colspan="4" class="empty">
                                    <i class="fa-regular fa-folder-open fa-2x"></i>
                                    <div class="mt-2 fw-bold">No matching results found.</div>
                                </td>
                            </tr>
                        </c:when>

                        <c:otherwise>
                            <c:forEach var="g" items="${groups}">
                                <c:set var="rows" value="${g.links}" />
                                <c:set var="rowCount" value="${fn:length(rows)}" />

                                <c:forEach var="sa" items="${rows}" varStatus="st">
                                    <tr>
                                        <c:if test="${st.first}">
                                            <td class="fw-bold"
                                                rowspan="${rowCount}"
                                                style="vertical-align: middle;">
                                                <i class="fa-solid fa-clapperboard text-primary"></i>
                                                <c:out value="${g.show.showName}" />
                                            </td>
                                        </c:if>

                                        <td class="fw-bold">
                                            <i class="fa-solid fa-user text-secondary"></i>
                                            <a href="javascript:void(0)"
                                               class="artist-link"
                                               data-bs-toggle="modal"
                                               data-bs-target="#artistInfoModal"
                                               data-artist-id="${sa.artistID.artistID}"
                                               data-artist-name="${sa.artistID.name}"
                                               data-artist-role="${sa.artistID.role}">
                                                <c:out value="${sa.artistID.name}" />
                                            </a>
                                        </td>

                                        <td>
                                            <span class="role-chip">
                                                <i class="fa-solid fa-id-badge"></i>
                                                <c:out value="${sa.artistID.role}" />
                                            </span>
                                        </td>

                                        <td class="text-nowrap">
                                            <button type="button"
                                                    class="btn btn-danger btn-sm fw-bold"
                                                    data-bs-toggle="modal"
                                                    data-bs-target="#confirmDeleteShowArtistModal"
                                                    data-href="${pageContext.request.contextPath}/admin/showArtist/delete?showId=${sa.showID.showID}&artistId=${sa.artistID.artistID}"
                                                    data-show="${sa.showID.showName}"
                                                    data-artist="${sa.artistID.name}">
                                                <i class="fa-solid fa-user-xmark"></i> Remove
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>

                    </tbody>
                </table>
            </div>
        </div>

        <!-- PAGINATION -->
        <div class="d-flex justify-content-between align-items-center mt-3">
            <div class="text-white-50 fw-bold">
                Shows per page: <span class="text-white">6</span>
            </div>

            <nav aria-label="Page navigation">
                <ul class="pagination mb-0">
                    <c:set var="qParam" value="${not empty q ? '&q=' += q : ''}" />

                    <li class="page-item ${page == 1 ? 'disabled' : ''}">
                        <a class="page-link"
                           href="${pageContext.request.contextPath}/admin/showArtist?page=${page-1}${not empty q ? '&q=' : ''}${not empty q ? q : ''}">
                            <i class="fa-solid fa-chevron-left"></i>
                        </a>
                    </li>

                    <c:forEach var="p" begin="1" end="${totalPages}">
                        <li class="page-item ${p == page ? 'active' : ''}">
                            <a class="page-link"
                               href="${pageContext.request.contextPath}/admin/showArtist?page=${p}${not empty q ? '&q=' : ''}${not empty q ? q : ''}">
                                ${p}
                            </a>
                        </li>
                    </c:forEach>

                    <li class="page-item ${page == totalPages ? 'disabled' : ''}">
                        <a class="page-link"
                           href="${pageContext.request.contextPath}/admin/showArtist?page=${page+1}${not empty q ? '&q=' : ''}${not empty q ? q : ''}">
                            <i class="fa-solid fa-chevron-right"></i>
                        </a>
                    </li>
                </ul>
            </nav>
        </div>

    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<!-- DELETE MODAL -->
<div class="modal fade" id="confirmDeleteShowArtistModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title fw-bold">
                    <i class="fa-solid fa-triangle-exclamation text-danger me-2"></i>
                    Confirm removing artist from show
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body">
                <div class="alert alert-danger mb-0">
                    Are you sure you want to remove artist
                    <b id="delArtistName">—</b>
                    from show
                    <b id="delShowName">—</b>
                    ?
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fa-solid fa-xmark me-1"></i> Cancel
                </button>
                <a href="#" id="delDeleteLink" class="btn btn-danger">
                    <i class="fa-solid fa-user-xmark me-1"></i> Confirm remove
                </a>
            </div>

        </div>
    </div>
</div>

<!-- ARTIST INFO MODAL -->
<div class="modal fade" id="artistInfoModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content" style="border-radius:18px; overflow:hidden;">
            <div class="modal-header" style="background:#0f1b33; color:#e8efff; border:none;">
                <h5 class="modal-title fw-bold mb-0">
                    <i class="fa-solid fa-id-card me-2"></i> Artist information
                </h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body text-dark">
                <div class="d-flex align-items-start gap-3">
                    <div style="width:52px;height:52px;border-radius:16px;display:grid;place-items:center;background:rgba(6,182,212,.12);">
                        <i class="fa-solid fa-user text-info fs-4"></i>
                    </div>
                    <div style="flex:1;">
                        <div class="fw-bold fs-5" id="artName">—</div>
                        <div class="text-secondary mt-1">
                            <div><b>Artist ID:</b> <span id="artId">—</span></div>
                            <div class="mt-1"><b>Role:</b> <span id="artRole">—</span></div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal-footer" style="border:none;">
                <button type="button" class="btn btn-outline-dark fw-bold" data-bs-dismiss="modal" style="border-radius:14px;">
                    <i class="fa-solid fa-xmark"></i> Close
                </button>
            </div>
        </div>
    </div>
</div>

<script>
    // delete modal
    const deleteModalEl = document.getElementById('confirmDeleteShowArtistModal');
    if (deleteModalEl) {
        deleteModalEl.addEventListener('show.bs.modal', function (event) {
            const trigger = event.relatedTarget;
            const href = trigger.getAttribute('data-href');
            const showName = trigger.getAttribute('data-show');
            const artistName = trigger.getAttribute('data-artist');

            document.getElementById('delDeleteLink').setAttribute('href', href);
            document.getElementById('delShowName').textContent = showName || '—';
            document.getElementById('delArtistName').textContent = artistName || '—';
        });
    }

    // artist modal
    const artistModalEl = document.getElementById('artistInfoModal');
    if (artistModalEl) {
        artistModalEl.addEventListener('show.bs.modal', function (event) {
            const trigger = event.relatedTarget;
            document.getElementById("artId").textContent = trigger.getAttribute("data-artist-id") || "—";
            document.getElementById("artName").textContent = trigger.getAttribute("data-artist-name") || "—";
            document.getElementById("artRole").textContent = trigger.getAttribute("data-artist-role") || "—";
        });
    }
</script>

</body>
</html>
