<%-- 
    Document   : footer
    Created on : Dec 5, 2025, 2:40:14 PM
    Author     : DANG KHOA
--%>

<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<fmt:setBundle basename="i18n.messages"/>

<footer class="site-footer">
    <div class="footer-content">
        <div class="footer-section about">
            <div class="footer-logo">
                <img src="${pageContext.request.contextPath}/assets/images/logo.jpg"
                     alt="<fmt:message key='footer.logoAlt'/>"
                     class="footer-logo-img"
                     onerror="this.style.display='none';">
                <span class="footer-brand">BookingStage</span>
            </div>

            <p style="line-height: 1.6;">
                <fmt:message key="footer.aboutText"/>
            </p>

            <div class="social-icons mt-3">
                <a href="#" class="social-link" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                <a href="#" class="social-link" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                <a href="#" class="social-link" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
                <a href="#" class="social-link" aria-label="TikTok"><i class="fab fa-tiktok"></i></a>
            </div>
        </div>

        <div class="footer-section">
            <h3 class="footer-heading"><fmt:message key="footer.quickLinks.title"/></h3>
            <ul class="footer-links list-unstyled">
                <li><a href="${pageContext.request.contextPath}/about"><fmt:message key="footer.quickLinks.about"/></a></li>
                <li><a href="${pageContext.request.contextPath}/shows"><fmt:message key="footer.quickLinks.shows"/></a></li>
                <li><a href="${pageContext.request.contextPath}/schedule"><fmt:message key="footer.quickLinks.schedule"/></a></li>
                <li><a href="${pageContext.request.contextPath}/news"><fmt:message key="footer.quickLinks.news"/></a></li>
                <li><a href="${pageContext.request.contextPath}/contact"><fmt:message key="footer.quickLinks.contact"/></a></li>
            </ul>
        </div>

        <div class="footer-section">
            <h3 class="footer-heading"><fmt:message key="footer.support.title"/></h3>
            <ul class="footer-links list-unstyled">
                <li><a href="${pageContext.request.contextPath}/pages/guide.jsp"><fmt:message key="footer.support.guide"/></a></li>
                <li><a href="${pageContext.request.contextPath}/pages/policy.jsp"><fmt:message key="footer.support.policy"/></a></li>
                <li><a href="${pageContext.request.contextPath}/pages/faq.jsp"><fmt:message key="footer.support.faq"/></a></li>
                <li><a href="${pageContext.request.contextPath}/pages/terms.jsp"><fmt:message key="footer.support.terms"/></a></li>
                <li><a href="${pageContext.request.contextPath}/pages/privacy.jsp"><fmt:message key="footer.support.privacy"/></a></li>
            </ul>
        </div>

        <div class="footer-section">
            <h3 class="footer-heading"><fmt:message key="footer.contact.title"/></h3>
            <div class="contact-list">
                <a href="https://maps.google.com" target="_blank" class="contact-item">
                    <span class="contact-icon"><i class="fas fa-map-marker-alt"></i></span>
                    <span class="text-content"><fmt:message key="footer.contact.address"/></span>
                </a>

                <a href="tel:1900xxxx" class="contact-item">
                    <span class="contact-icon"><i class="fas fa-phone-alt"></i></span>
                    <span class="text-content"><fmt:message key="footer.contact.hotline"/></span>
                </a>

                <a href="mailto:support@bookingstage.vn" class="contact-item">
                    <span class="contact-icon"><i class="fas fa-envelope"></i></span>
                    <span class="text-content">support@bookingstage.vn</span>
                </a>

                <div class="contact-item">
                    <span class="contact-icon"><i class="far fa-clock"></i></span>
                    <span class="text-content"><fmt:message key="footer.contact.hours"/></span>
                </div>
            </div>
        </div>
    </div>

    <div class="footer-bottom">
        <span><fmt:message key="footer.bottom"/></span>
    </div>
</footer>
