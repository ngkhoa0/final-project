<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>

<c:set var="lang" value="${not empty param.lang ? param.lang : (not empty sessionScope.lang ? sessionScope.lang : 'vi')}" scope="session"/>
<fmt:setLocale value="${sessionScope.lang}" scope="session"/>
<fmt:setBundle basename="i18n.messages"/>

<html lang="${sessionScope.lang}">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><fmt:message key="terms.title"/></title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600&family=Playfair+Display:ital,wght@0,400;0,600;0,700;1,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        /* ===== LUXURY THEME VARIABLES ===== */
        :root {
            --bg-color: #080808;
            --gold-primary: #d4af37;
            --text-primary: #e0e0e0;
            --text-muted: #999;
            --glass-bg: rgba(255, 255, 255, 0.03);
            --border-light: rgba(212, 175, 55, 0.2);
            --danger-color: #a83232;
            --danger-bg: rgba(168, 50, 50, 0.1);
        }

        body {
            font-family: 'Montserrat', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-primary);
            padding-top: 80px;
            min-height: 100vh;
            line-height: 1.8;
            background-image: radial-gradient(circle at 50% 0%, #1a1a1a 0%, #080808 60%);
        }

        .luxury-container {
            max-width: 900px;
            margin: 0 auto;
            padding: 60px 20px 100px;
        }

        /* --- HEADER STYLE --- */
        .page-header {
            text-align: center;
            margin-bottom: 70px;
            animation: fadeInDown 0.8s ease;
        }

        .page-header h1 {
            font-family: 'Playfair Display', serif;
            font-size: 3.5rem;
            font-weight: 700;
            font-style: italic;
            background: linear-gradient(135deg, #fff 0%, #d4af37 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }

        .page-header .update-date {
            font-size: 0.9rem;
            color: var(--text-muted);
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        /* --- INTRO BOX --- */
        .intro-box {
            border-left: 2px solid var(--gold-primary);
            padding: 20px 30px;
            background: linear-gradient(90deg, var(--glass-bg) 0%, transparent 100%);
            margin-bottom: 60px;
            color: #ccc;
            font-style: italic;
            font-family: 'Playfair Display', serif;
            font-size: 1.1rem;
        }

        /* --- SECTION STYLES --- */
        .section-title {
            font-family: 'Playfair Display', serif;
            color: var(--gold-primary);
            font-size: 1.8rem;
            margin-top: 50px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .section-title::after {
            content: '';
            flex: 1;
            height: 1px;
            background: linear-gradient(to right, var(--border-light), transparent);
        }

        .content-block {
            margin-bottom: 20px;
            color: var(--text-muted);
            text-align: justify;
        }

        .sub-title {
            color: #fff;
            font-weight: 600;
            margin-top: 25px;
            margin-bottom: 10px;
            display: block;
            font-size: 1.1rem;
        }

        /* --- LIST STYLES (Custom bullets) --- */
        .gold-list {
            list-style: none;
            padding-left: 0;
            margin-bottom: 20px;
        }

        .gold-list li {
            position: relative;
            padding-left: 25px;
            margin-bottom: 10px;
            color: var(--text-muted);
        }

        .gold-list li::before {
            content: "✦"; /* Diamond symbol */
            position: absolute;
            left: 0;
            color: var(--gold-primary);
            font-size: 0.8rem;
            top: 4px;
        }

        /* --- TABLE OF CONTENTS (Styled as a card) --- */
        .toc-card {
            background: var(--glass-bg);
            border: 1px solid var(--border-light);
            padding: 30px;
            border-radius: 4px;
            margin-bottom: 60px;
        }

        .toc-card h3 {
            font-family: 'Playfair Display', serif;
            color: var(--gold-primary);
            margin-top: 0;
            margin-bottom: 20px;
            text-align: center;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .toc-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }

        .toc-link {
            color: var(--text-muted);
            text-decoration: none;
            padding: 8px 12px;
            border-radius: 4px;
            transition: all 0.3s ease;
            font-size: 0.95rem;
            border-left: 1px solid transparent;
        }

        .toc-link:hover {
            color: var(--gold-primary);
            background: rgba(212, 175, 55, 0.05);
            border-left: 1px solid var(--gold-primary);
            padding-left: 18px;
        }

        /* --- WARNING BOX (Prohibited Acts) --- */
        .warning-box {
            background: linear-gradient(135deg, var(--danger-bg) 0%, transparent 100%);
            border-left: 3px solid var(--danger-color);
            padding: 30px;
            border-radius: 4px;
            margin: 30px 0;
        }

        .warning-box h4 {
            color: #ff6b6b; /* Lighter red for dark mode */
            margin-top: 0;
            margin-bottom: 15px;
            font-family: 'Playfair Display', serif;
            font-size: 1.3rem;
        }

        .warning-list li::before {
            color: #ff6b6b;
            content: "✕";
        }

        /* --- CTA SECTION --- */
        .cta-section {
            text-align: center;
            margin-top: 80px;
            border-top: 1px solid var(--border-light);
            padding-top: 50px;
        }

        .btn-luxury {
            display: inline-block;
            padding: 15px 40px;
            border: 1px solid var(--gold-primary);
            color: var(--gold-primary);
            text-decoration: none;
            font-weight: 600;
            letter-spacing: 2px;
            text-transform: uppercase;
            transition: all 0.4s ease;
            background: transparent;
            margin-top: 20px;
        }

        .btn-luxury:hover {
            background: var(--gold-primary);
            color: #000;
            box-shadow: 0 0 20px rgba(212, 175, 55, 0.4);
        }

        /* --- ANIMATIONS --- */
        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .page-header h1 { font-size: 2.5rem; }
            .toc-grid { grid-template-columns: 1fr; }
            .luxury-container { padding: 40px 20px; }
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/layout/header.jsp" />

    <div class="luxury-container">

        <div class="page-header">
            <h1><fmt:message key="terms.h1"/></h1>
            <p class="update-date">
                <fmt:message key="terms.last_updated"/>: <fmt:message key="terms.last_updated_date"/>
            </p>
        </div>

        <div class="intro-box">
            "<fmt:message key="terms.intro.quote"/>"
        </div>

        <div class="toc-card">
            <h3><fmt:message key="terms.toc.title"/></h3>
            <div class="toc-grid">
                <a href="#sec1" class="toc-link"><fmt:message key="terms.toc.sec1"/></a>
                <a href="#sec2" class="toc-link"><fmt:message key="terms.toc.sec2"/></a>
                <a href="#sec3" class="toc-link"><fmt:message key="terms.toc.sec3"/></a>
                <a href="#sec4" class="toc-link"><fmt:message key="terms.toc.sec4"/></a>
                <a href="#sec5" class="toc-link"><fmt:message key="terms.toc.sec5"/></a>
                <a href="#sec6" class="toc-link"><fmt:message key="terms.toc.sec6"/></a>
                <a href="#sec7" class="toc-link"><fmt:message key="terms.toc.sec7"/></a>
                <a href="#sec8" class="toc-link"><fmt:message key="terms.toc.sec8"/></a>
            </div>
        </div>

        <div id="sec1" class="section-title"><fmt:message key="terms.sec1.title"/></div>
        <div class="content-block">
            <span class="sub-title"><fmt:message key="terms.sec1.sub1.title"/></span>
            <p><fmt:message key="terms.sec1.sub1.p1"/></p>

            <span class="sub-title"><fmt:message key="terms.sec1.sub2.title"/></span>
            <ul class="gold-list">
                <li><fmt:message key="terms.sec1.sub2.li1"/></li>
                <li><fmt:message key="terms.sec1.sub2.li2"/></li>
                <li><fmt:message key="terms.sec1.sub2.li3"/></li>
            </ul>
        </div>

        <div id="sec2" class="section-title"><fmt:message key="terms.sec2.title"/></div>
        <div class="content-block">
            <p><fmt:message key="terms.sec2.p1"/></p>
            <ul class="gold-list">
                <li><fmt:message key="terms.sec2.li1"/></li>
                <li><fmt:message key="terms.sec2.li2"/></li>
                <li><fmt:message key="terms.sec2.li3"/></li>
            </ul>
        </div>

        <div id="sec3" class="section-title"><fmt:message key="terms.sec3.title"/></div>
        <div class="content-block">
            <ul class="gold-list">
                <li><fmt:message key="terms.sec3.li1"/></li>
                <li><fmt:message key="terms.sec3.li2"/></li>
            </ul>
        </div>

        <div id="sec4" class="section-title"><fmt:message key="terms.sec4.title"/></div>
        <div class="content-block">
            <p><fmt:message key="terms.sec4.p1"/></p>
            <ul class="gold-list">
                <li><fmt:message key="terms.sec4.li1"/></li>
                <li><fmt:message key="terms.sec4.li2"/></li>
                <li><fmt:message key="terms.sec4.li3"/></li>
            </ul>
            <p>
                <em>
                    <fmt:message key="terms.sec4.detail_prefix"/>
                    <a href="${pageContext.request.contextPath}/pages/privacy.jsp" style="color: var(--gold-primary); text-decoration: none;">
                        <fmt:message key="terms.sec4.privacy_link_text"/>
                    </a>.
                </em>
            </p>
        </div>

        <div id="sec5" class="section-title"><fmt:message key="terms.sec5.title"/></div>
        <div class="content-block">
            <p><fmt:message key="terms.sec5.p1"/></p>
        </div>

        <div id="sec6" class="section-title"><fmt:message key="terms.sec6.title"/></div>
        <div class="warning-box">
            <h4><i class="fa-solid fa-ban"></i> <fmt:message key="terms.sec6.box_title"/></h4>
            <ul class="gold-list warning-list">
                <li><fmt:message key="terms.sec6.li1"/></li>
                <li><fmt:message key="terms.sec6.li2"/></li>
                <li><fmt:message key="terms.sec6.li3"/></li>
                <li><fmt:message key="terms.sec6.li4"/></li>
            </ul>
            <p style="color: #ff6b6b; font-size: 0.9rem; margin-top: 10px;">
                <fmt:message key="terms.sec6.note"/>
            </p>
        </div>

        <div id="sec7" class="section-title"><fmt:message key="terms.sec7.title"/></div>
        <div class="content-block">
            <p><fmt:message key="terms.sec7.p1"/></p>
            <ul class="gold-list">
                <li><fmt:message key="terms.sec7.li1"/></li>
                <li><fmt:message key="terms.sec7.li2"/></li>
                <li><fmt:message key="terms.sec7.li3"/></li>
            </ul>
        </div>

        <div id="sec8" class="section-title"><fmt:message key="terms.sec8.title"/></div>
        <div class="content-block">
            <p><fmt:message key="terms.sec8.p1"/></p>
        </div>

        <div class="cta-section">
            <p style="color: #fff; font-size: 1.2rem; font-family: 'Playfair Display', serif;">
                <fmt:message key="terms.cta.title"/>
            </p>
            <p style="color: var(--text-muted); margin-bottom: 20px;">
                <fmt:message key="terms.cta.subtitle"/>
            </p>

            <div style="margin-bottom: 30px; display: flex; justify-content: center; gap: 30px; flex-wrap: wrap; color: var(--gold-primary);">
                <span><i class="fa-solid fa-envelope"></i> <fmt:message key="terms.cta.email"/></span>
                <span><i class="fa-solid fa-phone"></i> <fmt:message key="terms.cta.phone"/></span>
            </div>

            <a href="${pageContext.request.contextPath}/contact" class="btn-luxury">
                <fmt:message key="terms.cta.button"/>
            </a>
        </div>

    </div>

    <jsp:include page="/WEB-INF/views/layout/footer.jsp" />
</body>
</html>
