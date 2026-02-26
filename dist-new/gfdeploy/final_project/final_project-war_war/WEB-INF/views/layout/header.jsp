<%--
    Document   : header
    Created on : Dec 5, 2025
    Author     : DANG KHOA
--%>
<%@ page pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%-- =========================================================
     1) INIT LOCALE + BUNDLE (SAFE)
   ========================================================= --%>
<c:set var="cookieLang" value="${not empty cookie.lang ? cookie.lang.value : ''}" />

<!-- ✅ Ưu tiên lang theo thứ tự: JSTL session key -> session.lang -> session.locale -> cookie -> default vi_VN -->
<c:set var="rawLang"
       value="${not empty sessionScope['javax.servlet.jsp.jstl.fmt.locale.session'] ? sessionScope['javax.servlet.jsp.jstl.fmt.locale.session']
                : (not empty sessionScope.lang ? sessionScope.lang
                : (not empty sessionScope.locale ? sessionScope.locale
                : (not empty cookieLang ? cookieLang : 'vi_VN')))}" />

<c:set var="normLang" value="${fn:replace(rawLang, '-', '_')}" />
<c:set var="lang2" value="${fn:substring(normLang, 0, 2)}" />

<!-- ✅ Allow list (giữ nguyên logic cũ nhưng mở rộng thêm hi). Nếu không hợp lệ -> vi -->
<c:choose>
    <c:when test="${lang2 == 'vi' or lang2 == 'en' or lang2 == 'ja'
                    or lang2 == 'th' or lang2 == 'zh' or lang2 == 'ko'
                    or lang2 == 'hi'}">
        <%-- ok --%>
    </c:when>
    <c:otherwise>
        <c:set var="lang2" value="vi"/>
    </c:otherwise>
</c:choose>

<!-- ✅ Dùng full locale nếu có (vd: hi_IN, en_US...), nếu không thì dùng lang2 (page-scope, không ghi session) -->
<c:set var="locale" value="${fn:contains(normLang, '_') ? normLang : lang2}" />
<fmt:setLocale value="${locale}" scope="session" />

<fmt:setBundle basename="i18n.messages" />

<c:set var="lc" value="${lang2}" />

<script>
    // Ensure global objects
    window.I18N = window.I18N || {};
    window.I18N.common = window.I18N.common || {};
    window.I18N.auth = window.I18N.auth || {};

    // expose ctx for auth.js (BẮT BUỘC)
    window.CTX = "${pageContext.request.contextPath}";

    // common
    window.I18N.common.systemError = "<fmt:message key='common.err.system'/>";

    // ===== LOGIN =====
    window.I18N.auth.requiredEmail = "<fmt:message key='login.err.emailRequired'/>";
    window.I18N.auth.invalidEmail = "<fmt:message key='login.err.emailInvalid'/>";
    window.I18N.auth.requiredPassword = "<fmt:message key='login.err.passwordRequired'/>";
    window.I18N.auth.invalidCredentials = "<fmt:message key='login.err.invalidCredentials'/>";
    window.I18N.auth.loginFailed = "<fmt:message key='login.err.failed'/>";

    // ===== REGISTER =====
    window.I18N.auth.requiredFullName = "<fmt:message key='register.err.fullNameRequired'/>";
    // dùng lại requiredEmail/invalidEmail/requiredPassword ở trên (OK)
    window.I18N.auth.emailExists = "<fmt:message key='register.err.emailExists'/>";
    window.I18N.auth.registerFailed = "<fmt:message key='register.err.failed'/>";
    window.I18N.auth.registerSuccess = "<fmt:message key='register.success'/>";

    // ===== FORGOT PASSWORD =====
    window.I18N.auth.requiredNewPassword = "<fmt:message key='forgot.err.newPasswordRequired'/>";
    window.I18N.auth.requiredConfirmPassword = "<fmt:message key='forgot.err.confirmPasswordRequired'/>";
    window.I18N.auth.passwordNotMatch = "<fmt:message key='forgot.err.passwordNotMatch'/>";
    window.I18N.auth.emailNotFound = "<fmt:message key='forgot.err.emailNotFound'/>";
    window.I18N.auth.forgotFailed = "<fmt:message key='forgot.err.failed'/>";
    window.I18N.auth.forgotSuccess = "<fmt:message key='forgot.success'/>";

    // alias để auth.js đọc I.systemError (trong code bạn đang dùng)
    window.I18N.auth.systemError = window.I18N.common.systemError;
</script>


<%-- =========================================================
     2) FONT + CSS
   ========================================================= --%>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<c:choose>
    <c:when test="${lc eq 'zh'}">
        <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+SC:wght@400;500;600;700&display=swap" rel="stylesheet">
    </c:when>
    <c:when test="${lc eq 'ja'}">
        <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+JP:wght@400;500;600;700&display=swap" rel="stylesheet">
    </c:when>
    <c:when test="${lc eq 'ko'}">
        <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;500;700&display=swap" rel="stylesheet">
    </c:when>
    <c:when test="${lc eq 'th'}">
        <link href="https://fonts.googleapis.com/css2?family=Noto+Sans+Thai:wght@400;500;600;700&display=swap" rel="stylesheet">
    </c:when>
</c:choose>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,500;0,600;0,700;1,400&display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,800;1,400&display=swap" rel="stylesheet">

<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

<style>
    /* ===== FIX FORCE: Language nằm bên phải Login/Register ===== */
    .site-header .header-right{
        display:flex !important;
        align-items:center !important;
        justify-content:flex-end !important;
        gap:14px !important;
        margin-left:auto !important;
        white-space:nowrap !important;
    }
    .site-header .header-right > *{
        flex:0 0 auto !important;
    }
    .site-header .header-right .auth{
        order:1 !important;
    }
    .site-header .header-right .lang-dropdown{
        order:2 !important;
        margin-left:10px !important;
    }
    .site-header .header-right .hamburger{
        order:3 !important;
    }
</style>

<%-- =========================================================
     3) JS i18n dictionary + CTX
   ========================================================= --%>
<script>
    window.I18N = window.I18N || {};
    window.I18N.common = window.I18N.common || {};

    // giữ kiểu cũ
    window.I18N.common["err.system"] = "<fmt:message key='common.err.system'/>";

    // ✅ thêm kiểu flat-map để auth.js đọc "common.err.system"
    window.I18N["common.err.system"] = window.I18N.common["err.system"];

    // ✅ expose ctx cho auth.js
    window.CTX = "${pageContext.request.contextPath}";
</script>

<header class="site-header">
    <div class="header-inner">

        <a href="${pageContext.request.contextPath}/" class="brand">
            <img src="${pageContext.request.contextPath}/assets/images/logo.jpg"
                 alt="<fmt:message key='header.logoAlt'/>"
                 class="brand-logo"
                 onerror="this.style.display='none'; this.nextElementSibling.style.display='inline';">
            <span class="brand-fallback" style="display:none;">🎭</span>
            <span class="brand-name">BookingStage</span>
        </a>

        <%-- ================= NAV ================= --%>
        <nav class="nav">
            <ul class="nav-list">
                <li class="nav-item"><a href="${pageContext.request.contextPath}/"><fmt:message key="nav.home"/></a></li>
                <li class="nav-item"><a href="${pageContext.request.contextPath}/shows"><fmt:message key="nav.shows"/></a></li>
                <li class="nav-item"><a href="${pageContext.request.contextPath}/showSchedule"><fmt:message key="nav.schedule"/></a></li>
                <li class="nav-item"><a href="${pageContext.request.contextPath}/seats/layout"><fmt:message key="nav.buyTicket"/></a></li>

                <!-- ✅ EVENTS -->
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/events">
                        <fmt:message key="nav.events"/>
                    </a>
                </li>

                <li class="nav-item"><a href="${pageContext.request.contextPath}/news"><fmt:message key="nav.news"/></a></li>
                <li class="nav-item"><a href="${pageContext.request.contextPath}/job"><fmt:message key="nav.job"/></a></li>
                 <c:if test="${not empty sessionScope.user}">
            <li class="nav-item">
                <a href="${pageContext.request.contextPath}/my-tickets">
                    🎫 
                </a>
            </li>
        </c:if>
            </ul>
        </nav>

        <%-- ================= RIGHT SIDE ================= --%>
        <div class="header-right">

            <%-- AUTH --%>
            <div class="auth">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="${pageContext.request.contextPath}/profile" class="user-greeting">
                            <i class="fa-solid fa-user"></i>
                            ${sessionScope.user.fullName}
                        </a>

                        <a href="${pageContext.request.contextPath}/logout"
                           class="btn btn-outline-gold">
                            <fmt:message key="auth.logout"/>
                        </a>
                    </c:when>
                    <c:otherwise>
                        <button class="btn btn-gold" type="button" onclick="openLoginModal()">
                            <fmt:message key="auth.login"/>
                        </button>
                        <button class="btn btn-outline-gold" type="button" onclick="openRegisterModal()">
                            <fmt:message key="auth.register"/>
                        </button>
                    </c:otherwise>
                </c:choose>
            </div>

            <%-- LANGUAGE --%>
            <div class="lang-dropdown" style="display:flex; align-items:center; gap:10px;">
                <i class="fa-solid fa-globe" style="color:#d4af37;"></i>
                <select id="langSelect"
                        style="background: rgba(0,0,0,0.6); color:#fff;
                        border:1px solid rgba(212,175,55,0.35);
                        padding:8px 10px; border-radius:12px;">
                    <option value="vi" ${lang2 eq 'vi' ? 'selected' : ''}>VIETNAMESE</option>
                    <option value="en" ${lang2 eq 'en' ? 'selected' : ''}>ENLISH</option>
                    <option value="ja" ${lang2 eq 'ja' ? 'selected' : ''}>JAPANESE</option>
                    <option value="th" ${lang2 eq 'th' ? 'selected' : ''}>THAILAND</option>
                    <option value="zh" ${lang2 eq 'zh' ? 'selected' : ''}>CHINESE</option>
                    <option value="ko" ${lang2 eq 'ko' ? 'selected' : ''}>KOREA</option>
                    <option value="hi" ${lang2 eq 'hi' ? 'selected' : ''}>HINDI</option>
                </select>
            </div>

            <button class="hamburger" id="hamburger"
                    aria-label="<fmt:message key='header.openMenu'/>">
                <span></span><span></span><span></span>
            </button>
        </div>
    </div>
</header>

<%-- ================= LANGUAGE SWITCH SCRIPT ================= --%>
<script>
    (function () {
        const select = document.getElementById("langSelect");
        if (!select)
            return;

        const ctx = "${pageContext.request.contextPath}";
        select.addEventListener("change", function () {
            const lang = this.value;
            const url = new URL(window.location.href);
            // remove existing lang param to keep URL clean
            url.searchParams.delete("lang");
            const current = url.toString();
            window.location.href =
                    ctx + "/changeLanguage?lang=" + encodeURIComponent(lang) +
                    "&redirect=" + encodeURIComponent(current);
        });
    })();
</script>

<!-- Auth modal -->
<div id="authModal" class="modal" style="display:none;">
    <div class="modal-content glass">
        <span class="close" onclick="closeAuthModal()" aria-label="<fmt:message key='common.close'/>">&times;</span>

        <div id="loginForm">
            <h3 class="modal-title">🎭 <fmt:message key="auth.login"/></h3>
            <form id="loginFormElement">
                <input type="text" name="email" placeholder="<fmt:message key='auth.email'/>" autocomplete="username">
                <span id="loginEmailError" class="field-error"></span>

                <div class="password-wrapper">
                    <input type="password" id="loginPass" name="password" placeholder="<fmt:message key='auth.password'/>" autocomplete="current-password">
                    <i class="fa-regular fa-eye toggle-icon" style="color: #d4af37" onclick="togglePassword('loginPass', this)">️</i>
                </div>
                <span id="loginPasswordError" class="field-error"></span>

                <button type="submit" class="btn btn-gold w-full"><fmt:message key="auth.login"/></button>
            </form>

            <div class="forgot-password">
                <a href="#" onclick="openForgotPasswordModal();
                        closeAuthModal();
                        return false;">
                    <fmt:message key="auth.forgotPassword"/>
                </a>
            </div>

            <div class="switch-link">
                <fmt:message key="auth.noAccount"/>
                <a href="#" onclick="openRegisterModal();
                        return false;"><fmt:message key="auth.registerNow"/></a>
            </div>
        </div>

        <div id="registerForm" style="display:none;">
            <h3 class="modal-title">🎭 <fmt:message key="auth.register"/></h3>
            <form id="registerFormElement">
                <input type="text" name="fullName" placeholder="<fmt:message key='auth.fullName'/>" autocomplete="name">
                <span id="registerFullNameError" class="field-error"></span>

                <input type="text" name="email" placeholder="<fmt:message key='auth.email'/>" autocomplete="email">
                <span id="registerEmailError" class="field-error"></span>

                <div class="password-wrapper">
                    <input type="password" id="regPass" name="password" placeholder="<fmt:message key='auth.password'/>" autocomplete="new-password">
                    <i class="fa-regular fa-eye toggle-icon" style="color: #d4af37;" onclick="togglePassword('regPass', this)">️</i>
                </div>
                <span id="registerPasswordError" class="field-error"></span>

                <span id="registerSuccessMessage" class="field-success"></span>

                <button type="submit" class="btn btn-gold w-full"><fmt:message key="auth.createAccount"/></button>
            </form>

            <div class="switch-link">
                <fmt:message key="auth.haveAccount"/>
                <a href="#" onclick="openLoginModal(); return false;"><fmt:message key="auth.login"/></a>
            </div>
        </div>
    </div>
</div>

<!-- Forgot Password Modal -->
<div id="forgotPasswordModal" class="modal" style="display:none;">
    <div class="modal-content glass">
        <span class="close" onclick="closeForgotPasswordModal()" aria-label="<fmt:message key='common.close'/>">&times;</span>

        <h3 class="modal-title">🔑 <fmt:message key="auth.forgotPasswordTitle"/></h3>

        <form id="forgotPasswordForm">
            <input type="text" name="email" placeholder="<fmt:message key='auth.enterEmail'/>">
            <span id="forgotEmailError" class="field-error"></span>

            <div class="password-wrapper">
                <input type="password" id="forgotNewPass" name="newPassword" placeholder="<fmt:message key='auth.newPassword'/>" autocomplete="new-password">
                <i class="fa-regular fa-eye toggle-icon" style="color: #d4af37;" onclick="togglePassword('forgotNewPass', this)"></i>
            </div>
            <span id="forgotNewPasswordError" class="field-error"></span>

            <div class="password-wrapper">
                <input type="password" id="forgotConfirmPass" name="confirmPassword" placeholder="<fmt:message key='auth.confirmPassword'/>" autocomplete="new-password">
                <i class="fa-regular fa-eye toggle-icon" style="color: #d4af37;" onclick="togglePassword('forgotConfirmPass', this)"></i>
            </div>
            <span id="forgotConfirmPasswordError" class="field-error"></span>

            <span id="forgotSuccessMessage" class="field-success"></span>

            <button type="submit" class="btn btn-gold w-full"><fmt:message key="auth.sendRequest"/></button>
        </form>

        <div class="switch-link">
            <fmt:message key="auth.rememberPassword"/>
            <a href="#" onclick="closeForgotPasswordModal(); openLoginModal(); return false;"><fmt:message key="auth.login"/></a>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script src="${pageContext.request.contextPath}/js/auth.js"></script>