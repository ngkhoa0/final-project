/**
 * ==========================================
 * REVENUE ANALYSIS DASHBOARD - JAVASCRIPT
 * File: js/admin/revenue-list.js
 * ==========================================
 */

(function () {
    'use strict';

    // ==================== INITIALIZE ON PAGE LOAD ====================
    document.addEventListener('DOMContentLoaded', function () {
        initRevenueChart();
        initRefreshButton();
        initTableInteractions();
    });

    // ==================== REVENUE CHART ====================
    function initRevenueChart() {
        const chartCanvas = document.getElementById('revenueChart');

        if (!chartCanvas) {
            console.warn('⚠️ Chart canvas not found');
            return;
        }

        // Get data from JSP (rendered into arrays)
        if (typeof dates === 'undefined' || typeof revenues === 'undefined') {
            console.warn('⚠️ Chart data not available');
            return;
        }

        if (dates.length === 0 || revenues.length === 0) {
            chartCanvas.parentElement.innerHTML = `
                <div style="height: 350px; display: flex; align-items: center; justify-content: center; color: #94a3b8;">
                    <div style="text-align: center;">
                        <i class="fa-regular fa-chart-line fa-3x mb-3" style="opacity: 0.3;"></i>
                        <p>No chart data yet</p>
                    </div>
                </div>
            `;
            return;
        }

        // Create gradient for the chart
        const ctx = chartCanvas.getContext('2d');
        const gradientFill = ctx.createLinearGradient(0, 0, 0, 400);
        gradientFill.addColorStop(0, 'rgba(59, 130, 246, 0.5)');
        gradientFill.addColorStop(0.5, 'rgba(59, 130, 246, 0.2)');
        gradientFill.addColorStop(1, 'rgba(59, 130, 246, 0)');

        // Initialize Chart.js
        new Chart(ctx, {
            type: 'line',
            data: {
                labels: dates.slice().reverse(), // Reverse to show from oldest to newest
                datasets: [{
                    label: 'Actual Revenue (VND)',
                    data: revenues.slice().reverse(),
                    borderColor: '#60a5fa',
                    backgroundColor: gradientFill,
                    borderWidth: 3,
                    pointBackgroundColor: '#ffffff',
                    pointBorderColor: '#60a5fa',
                    pointBorderWidth: 2,
                    pointRadius: 5,
                    pointHoverRadius: 8,
                    pointHoverBackgroundColor: '#60a5fa',
                    pointHoverBorderColor: '#ffffff',
                    fill: true,
                    tension: 0.4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        backgroundColor: 'rgba(15, 23, 42, 0.95)',
                        titleColor: '#60a5fa',
                        bodyColor: '#f8fafc',
                        borderColor: '#334155',
                        borderWidth: 1,
                        padding: 16,
                        displayColors: false,
                        titleFont: {
                            size: 14,
                            weight: 'bold'
                        },
                        bodyFont: {
                            size: 13
                        },
                        callbacks: {
                            title: function (context) {
                                return 'Date ' + context[0].label;
                            },
                            label: function (context) {
                                const value = context.parsed.y || 0;
                                return 'Revenue: ' + formatCurrency(value);
                            }
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        grid: {
                            color: '#334155',
                            drawBorder: false,
                            lineWidth: 1
                        },
                        ticks: {
                            color: '#94a3b8',
                            font: {
                                size: 12
                            },
                            callback: function (value) {
                                return formatCurrency(value);
                            },
                            padding: 10
                        }
                    },
                    x: {
                        grid: {
                            display: false,
                            drawBorder: false
                        },
                        ticks: {
                            color: '#94a3b8',
                            font: {
                                size: 12
                            },
                            padding: 10
                        }
                    }
                },
                interaction: {
                    intersect: false,
                    mode: 'index'
                },
                animation: {
                    duration: 1500,
                    easing: 'easeInOutQuart'
                }
            }
        });

        console.log('✅ Chart initialized with', dates.length, 'data points');
    }

    // ==================== REFRESH BUTTON ====================
    function initRefreshButton() {
        const refreshBtn = document.querySelector('.btn-refresh');

        if (refreshBtn) {
            refreshBtn.addEventListener('click', function (e) {
                e.preventDefault();

                // Add loading state
                const originalHTML = this.innerHTML;
                this.innerHTML = '<i class="fa-solid fa-spinner fa-spin me-2"></i> Loading...';
                this.disabled = true;

                // Reload after 500ms
                setTimeout(function () {
                    window.location.reload();
                }, 500);
            });
        }
    }

    // ==================== TABLE INTERACTIONS ====================
    function initTableInteractions() {
        // Highlight row on hover
        const tables = document.querySelectorAll('.table-hover tbody tr');

        tables.forEach(row => {
            row.addEventListener('mouseenter', function () {
                this.style.transform = 'scale(1.01)';
            });

            row.addEventListener('mouseleave', function () {
                this.style.transform = 'scale(1)';
            });
        });

        // Add animation for breakdown tables
        const breakdownRows = document.querySelectorAll('.breakdown-table tr');

        breakdownRows.forEach((row, index) => {
            row.style.animationDelay = (index * 0.1) + 's';
            row.classList.add('fade-in-row');
        });
    }

    // ==================== HELPER FUNCTIONS ====================

    /**
     * Format currency with Vietnamese locale
     */
    function formatCurrency(amount) {
        if (typeof amount !== 'number') {
            amount = parseFloat(amount) || 0;
        }
        return new Intl.NumberFormat('vi-VN').format(amount) + ' ₫';
    }

    /**
     * Format number with thousand separators (Vietnamese locale)
     */
    function formatNumber(num) {
        if (typeof num !== 'number') {
            num = parseFloat(num) || 0;
        }
        return new Intl.NumberFormat('vi-VN').format(num);
    }

    /**
     * Animate value from start to end
     */
    function animateValue(element, start, end, duration) {
        if (!element) return;

        const range = end - start;
        const increment = range / (duration / 16); // 60fps
        let current = start;

        const timer = setInterval(function () {
            current += increment;
            if ((increment > 0 && current >= end) || (increment < 0 && current <= end)) {
                current = end;
                clearInterval(timer);
            }
            element.textContent = formatCurrency(Math.round(current));
        }, 16);
    }

    // ==================== EXPORT FUNCTIONS (optional) ====================
    window.RevenueAnalytics = {
        formatCurrency: formatCurrency,
        formatNumber: formatNumber,
        animateValue: animateValue
    };

})();

// ==================== CSS ANIMATION (APPEND AT THE END) ====================
const style = document.createElement('style');
style.textContent = `
    @keyframes fade-in-row {
        from {
            opacity: 0;
            transform: translateX(-20px);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    .fade-in-row {
        animation: fade-in-row 0.5s ease-out forwards;
        opacity: 0;
    }

    .table-hover tbody tr {
        transition: transform 0.2s ease, background-color 0.2s ease;
    }
`;
document.head.appendChild(style);
