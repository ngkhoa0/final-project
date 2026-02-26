<%@ page pageEncoding="UTF-8" %>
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
    <title><fmt:message key="cancel.title"/></title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500;600&family=Playfair+Display:ital,wght@0,400;0,600;0,700;1,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <style>
        :root {
            --bg-color: #080808;
            --gold-primary: #d4af37;
            --text-primary: #e0e0e0;
            --text-muted: #999;
            --glass-bg: rgba(255, 255, 255, 0.03);
            --border-light: rgba(212, 175, 55, 0.2);
            --danger-color: #a83232;
            --success-color: #2e7d32;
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

        /* --- HEADER --- */
        .page-header {
            text-align: center;
            margin-bottom: 70px;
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

        .page-header p {
            font-size: 1.1rem;
            color: var(--text-muted);
            letter-spacing: 1px;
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
        }

        /* --- SECTION TITLES --- */
        .section-title {
            font-family: 'Playfair Display', serif;
            color: var(--gold-primary);
            font-size: 2rem;
            margin-bottom: 30px;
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

        /* --- POLICY TIMELINE --- */
        .policy-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 60px;
        }

        .policy-card {
            background: var(--glass-bg);
            border: 1px solid var(--border-light);
            padding: 30px;
            border-radius: 4px;
            transition: transform 0.3s ease;
        }

        .policy-card:hover {
            transform: translateY(-5px);
            border-color: var(--gold-primary);
        }

        .policy-card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 1.5rem;
            margin-bottom: 15px;
            color: #fff;
        }

        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border: 1px solid;
            border-radius: 50px;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 15px;
        }

        .status-allow {
            border-color: var(--gold-primary);
            color: var(--gold-primary);
            background: rgba(212, 175, 55, 0.1);
        }

        .status-deny {
            border-color: var(--text-muted);
            color: var(--text-muted);
            background: rgba(255, 255, 255, 0.05);
        }

        /* --- CALCULATION BOX --- */
        .calc-wrapper {
            background: rgba(10, 10, 10, 0.8);
            border: 1px solid var(--border-light);
            padding: 40px;
            position: relative;
            margin-bottom: 60px;
        }

        .calc-wrapper::before {
            content: 'RECEIPT EXAMPLE';
            position: absolute;
            top: -10px;
            left: 20px;
            background: var(--bg-color);
            padding: 0 10px;
            font-size: 0.8rem;
            color: var(--gold-primary);
            letter-spacing: 2px;
        }

        .calc-row {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            border-bottom: 1px dashed rgba(255,255,255,0.1);
            color: #ccc;
        }

        .calc-row.total {
            border-bottom: none;
            border-top: 1px solid var(--gold-primary);
            margin-top: 10px;
            padding-top: 20px;
            color: var(--gold-primary);
            font-size: 1.2rem;
            font-family: 'Playfair Display', serif;
        }

        /* --- PROCESS STEPS --- */
        .process-list {
            list-style: none;
            padding: 0;
            margin-bottom: 60px;
        }

        .process-item {
            display: flex;
            gap: 20px;
            margin-bottom: 25px;
            align-items: flex-start;
        }

        .process-num {
            font-family: 'Playfair Display', serif;
            font-size: 2rem;
            color: var(--gold-primary);
            line-height: 1;
            opacity: 0.5;
        }

        .process-content h4 {
            color: #fff;
            margin-bottom: 5px;
            font-size: 1.1rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .process-content p {
            color: var(--text-muted);
            font-size: 0.95rem;
        }

        /* --- FAQ --- */
        .faq-item {
            margin-bottom: 30px;
        }

        .faq-question {
            color: #fff;
            font-size: 1.1rem;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .faq-question i {
            color: var(--gold-primary);
            font-size: 0.9rem;
        }

        .faq-answer {
            color: var(--text-muted);
            padding-left: 25px;
            font-size: 0.95rem;
        }

        /* --- CTA --- */
        .cta-section {
            text-align: center;
            margin-top: 60px;
            border-top: 1px solid var(--border-light);
            padding-top: 40px;
        }

        .btn-luxury {
            display: inline-block;
            padding: 15px 40px;
            border: 1px solid var(--gold-primary);
            color: var(--gold-primary);
            text-decoration: none;
            font-family: 'Montserrat', sans-serif;
            font-weight: 600;
            font-size: 0.9rem;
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

        @media (max-width: 768px) {
            .policy-grid { grid-template-columns: 1fr; }
            .page-header h1 { font-size: 2.5rem; }
            .luxury-container { padding: 40px 20px; }
        }
    </style>
</head>
<body>
    <%@ include file="/WEB-INF/views/layout/header.jsp" %>

    <div class="luxury-container">

        <div class="page-header">
            <h1><fmt:message key="cancel.h1"/></h1>
            <p><fmt:message key="cancel.subtitle"/></p>
        </div>

        <div class="intro-box">
            "<fmt:message key="cancel.intro.quote"/>"
        </div>

        <div class="section-title"><fmt:message key="cancel.section1.title"/></div>
        <div class="policy-grid">
            <div class="policy-card">
                <span class="status-badge status-allow"><fmt:message key="cancel.rule1.badge"/></span>
                <h3><fmt:message key="cancel.rule1.title"/></h3>
                <p style="color: #ccc;"><fmt:message key="cancel.rule1.desc"/></p>
                <ul style="color: var(--text-muted); font-size: 0.9rem; margin-top: 15px; padding-left: 20px;">
                    <li><fmt:message key="cancel.rule1.li1"/></li>
                    <li><fmt:message key="cancel.rule1.li2"/></li>
                    <li><fmt:message key="cancel.rule1.li3"/></li>
                </ul>
            </div>

            <div class="policy-card">
                <span class="status-badge status-deny"><fmt:message key="cancel.rule2.badge"/></span>
                <h3><fmt:message key="cancel.rule2.title"/></h3>
                <p style="color: #ccc;"><fmt:message key="cancel.rule2.desc"/></p>
                <ul style="color: var(--text-muted); font-size: 0.9rem; margin-top: 15px; padding-left: 20px;">
                    <li><fmt:message key="cancel.rule2.li1"/></li>
                    <li><fmt:message key="cancel.rule2.li2"/></li>
                </ul>
            </div>
        </div>

        <div class="section-title"><fmt:message key="cancel.section2.title"/></div>
        <div class="calc-wrapper">
            <div class="calc-row">
                <span><fmt:message key="cancel.calc.row1.label"/></span>
                <span><fmt:message key="cancel.calc.row1.value"/></span>
            </div>
            <div class="calc-row">
                <span><fmt:message key="cancel.calc.row2.label"/></span>
                <span style="color: var(--danger-color);"><fmt:message key="cancel.calc.row2.value"/></span>
            </div>
            <div class="calc-row total">
                <span><fmt:message key="cancel.calc.total.label"/></span>
                <span><fmt:message key="cancel.calc.total.value"/></span>
            </div>
            <div style="text-align: right; color: var(--text-muted); font-size: 0.85rem; margin-top: 15px;">
                <i class="fa-regular fa-clock"></i> <fmt:message key="cancel.calc.processing"/>
            </div>
        </div>

        <div class="section-title"><fmt:message key="cancel.section3.title"/></div>
        <ul class="process-list">
            <li class="process-item">
                <div class="process-num">01</div>
                <div class="process-content">
                    <h4><fmt:message key="cancel.process.1.title"/></h4>
                    <p><fmt:message key="cancel.process.1.desc"/></p>
                </div>
            </li>
            <li class="process-item">
                <div class="process-num">02</div>
                <div class="process-content">
                    <h4><fmt:message key="cancel.process.2.title"/></h4>
                    <p><fmt:message key="cancel.process.2.desc"/></p>
                </div>
            </li>
            <li class="process-item">
                <div class="process-num">03</div>
                <div class="process-content">
                    <h4><fmt:message key="cancel.process.3.title"/></h4>
                    <p><fmt:message key="cancel.process.3.desc"/></p>
                </div>
            </li>
        </ul>

        <div class="section-title"><fmt:message key="cancel.section4.title"/></div>
        <div class="faq-section">
            <div class="faq-item">
                <div class="faq-question"><i class="fa-solid fa-diamond"></i> <fmt:message key="cancel.faq.q1"/></div>
                <div class="faq-answer"><fmt:message key="cancel.faq.a1"/></div>
            </div>
            <div class="faq-item">
                <div class="faq-question"><i class="fa-solid fa-diamond"></i> <fmt:message key="cancel.faq.q2"/></div>
                <div class="faq-answer"><fmt:message key="cancel.faq.a2"/></div>
            </div>
            <div class="faq-item">
                <div class="faq-question"><i class="fa-solid fa-diamond"></i> <fmt:message key="cancel.faq.q3"/></div>
                <div class="faq-answer"><fmt:message key="cancel.faq.a3"/></div>
            </div>
        </div>

        <div class="cta-section">
            <p style="color: #fff; font-size: 1.2rem; font-family: 'Playfair Display', serif;">
                <fmt:message key="cancel.cta.title"/>
            </p>
            <p style="color: var(--text-muted); margin-bottom: 20px;">
                <fmt:message key="cancel.cta.subtitle"/>
            </p>
            <a href="${pageContext.request.contextPath}/contact" class="btn-luxury">
                <fmt:message key="cancel.cta.button"/>
            </a>
        </div>

    </div>

    <%@ include file="/WEB-INF/views/layout/footer.jsp" %>
</body>
</html>
