<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Ticket Check-in - QR Scanner</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
        <style>
            :root {
                --bg: #0b1220;
                --panel: #0f1b33;
                --muted: #8ea0c4;
                --line: rgba(255,255,255,.08);
            }

            body {
                background:
                    radial-gradient(1200px 700px at 20% -10%, rgba(79,70,229,.28), transparent 55%),
                    radial-gradient(900px 500px at 80% 0%, rgba(6,182,212,.22), transparent 60%),
                    linear-gradient(180deg, var(--bg), #070b14);
                min-height: 100vh;
                color: #e6ecff;
                font-family: system-ui, -apple-system, Segoe UI, Roboto, Arial, sans-serif;
            }

            .wrap {
                max-width: 860px;
                margin: 0 auto;
                padding: 22px 18px 28px;
            }

            .topbar {
                display: flex;
                gap: 12px;
                align-items: center;
                justify-content: space-between;
                padding: 14px 16px;
                border-radius: 18px;
                background: rgba(255,255,255,.06);
                border: 1px solid var(--line);
                backdrop-filter: blur(10px);
                box-shadow: 0 18px 55px rgba(0,0,0,.35);
            }

            .page-h {
                display: flex;
                gap: 12px;
                align-items: center;
            }

            .page-h h1 {
                font-size: 18px;
                margin: 0;
                font-weight: 900;
                letter-spacing: .2px;
            }

            .page-h .crumb {
                color: var(--muted);
                font-weight: 600;
                font-size: 12px;
            }

            .panel {
                margin-top: 14px;
                padding: 16px;
                border-radius: 18px;
                background: rgba(255,255,255,.06);
                border: 1px solid var(--line);
                backdrop-filter: blur(10px);
                box-shadow: 0 18px 55px rgba(0,0,0,.20);
            }

            .hint {
                color: var(--muted);
                font-weight: 650;
                font-size: 13px;
                margin-bottom: 10px;
            }

            .qr-input {
                height: 48px;
                font-weight: 750;
                letter-spacing: .3px;
            }

            .btn-checkin {
                height: 48px;
                font-weight: 900;
                border-radius: 14px;
            }

            .kbd {
                padding: 2px 8px;
                border-radius: 999px;
                background: rgba(255,255,255,.10);
                border: 1px solid var(--line);
                color: #e6ecff;
                font-weight: 800;
                font-size: 12px;
            }

            #video-container {
                position: relative;
                width: 100%;
                max-width: 500px;
                margin: 0 auto;
                border-radius: 14px;
                overflow: hidden;
                background: #000;
            }

            #qr-video {
                width: 100%;
                height: auto;
                display: block;
            }

            .scanner-overlay {
                position: absolute;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
                width: 250px;
                height: 250px;
                border: 3px solid #fbbf24;
                border-radius: 14px;
                box-shadow: 0 0 0 9999px rgba(0,0,0,.5);
                pointer-events: none;
            }

            .scanner-overlay::before,
            .scanner-overlay::after {
                content: '';
                position: absolute;
                width: 30px;
                height: 30px;
                border: 3px solid #fbbf24;
            }

            .scanner-overlay::before {
                top: -3px;
                left: -3px;
                border-right: none;
                border-bottom: none;
            }

            .scanner-overlay::after {
                bottom: -3px;
                right: -3px;
                border-left: none;
                border-top: none;
            }

            .scan-line {
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 2px;
                background: #fbbf24;
                box-shadow: 0 0 10px #fbbf24;
                animation: scan 2s linear infinite;
            }

            @keyframes scan {
                0%, 100% {
                    top: 0;
                }
                50% {
                    top: calc(100% - 2px);
                }
            }

            .camera-status {
                text-align: center;
                padding: 20px;
                color: var(--muted);
            }

            .result-item {
                padding: 12px;
                margin-bottom: 10px;
                border-radius: 10px;
                background: rgba(255,255,255,.05);
                border: 1px solid var(--line);
            }

            .result-success {
                background: rgba(34,197,94,.1);
                border-color: rgba(34,197,94,.3);
            }

            .result-error {
                background: rgba(239,68,68,.1);
                border-color: rgba(239,68,68,.3);
            }

            /* ✅ NEW: Back button styling to match this page */
            .btn-topbar {
                border-radius: 14px;
                font-weight: 900;
                border: 1px solid var(--line) !important;
                background: rgba(255,255,255,.06) !important;
                color: #e6ecff !important;
            }
            .btn-topbar:hover{
                background: rgba(255,255,255,.10) !important;
                color: #ffffff !important;
            }
        </style>
    </head>
    <body>
        <div class="wrap">
            <!-- TOPBAR -->
            <div class="topbar">
                <div class="page-h">
                    <div class="d-none d-md-grid" style="place-items:center; width:44px; height:44px; border-radius:16px; background:rgba(255,255,255,.08); border:1px solid var(--line);">
                        <i class="fa-solid fa-qrcode"></i>
                    </div>
                    <div>
                        <h1>Ticket Check-in</h1>
                        <div class="crumb">Admin / Ticket / Check-in</div>
                    </div>
                </div>

                <!-- ✅ NEW: Back to Dashboard -->
                <div class="d-flex gap-2">
                    <a class="btn btn-topbar" href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="fa-solid fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </div>

            <!-- SCANNER MODE TOGGLE -->
            <div class="panel">
                <div class="d-flex gap-2 mb-3">
                    <button class="btn btn-warning fw-bold flex-fill" id="btnScanMode" onclick="toggleMode('scan')">
                        <i class="fa-solid fa-camera"></i> Scan QR with Camera
                    </button>
                    <button class="btn btn-outline-light fw-bold flex-fill" id="btnManualMode" onclick="toggleMode('manual')">
                        <i class="fa-solid fa-keyboard"></i> Manual Input
                    </button>
                </div>

                <!-- SCAN MODE -->
                <div id="scanMode" style="display: none;">
                    <div class="hint">
                        <i class="fa-solid fa-info-circle"></i> Place the QR code inside the square frame to scan automatically.
                        <div class="mt-2 text-warning">
                            <small>
                                <i class="fa-solid fa-lightbulb"></i>
                                <strong>Tip:</strong> Keep the QR straight, ensure good lighting, and fill the yellow frame.
                            </small>
                        </div>
                    </div>

                    <div id="video-container">
                        <video id="qr-video" playsinline></video>
                        <div class="scanner-overlay">
                            <div class="scan-line"></div>
                        </div>
                    </div>

                    <div class="camera-status mt-3" id="cameraStatus">
                        <i class="fa-solid fa-circle-notch fa-spin"></i> Starting camera...
                    </div>

                    <div class="mt-3 text-center">
                        <button class="btn btn-danger fw-bold" onclick="stopCamera()" style="border-radius: 14px;">
                            <i class="fa-solid fa-stop"></i> Stop Camera
                        </button>
                    </div>
                </div>

                <!-- MANUAL MODE -->
                <div id="manualMode">
                    <div class="hint">
                        Type or paste the QR code into the field below.
                        <span class="ms-2 kbd">Enter</span>
                    </div>

                    <form id="manualForm" onsubmit="handleManualSubmit(event)">
                        <div class="row g-2 align-items-center">
                            <div class="col-md-9">
                                <div class="input-group">
                                    <span class="input-group-text bg-white">
                                        <i class="fa-solid fa-qrcode"></i>
                                    </span>
                                    <input type="text"
                                           id="qrCodeInput"
                                           class="form-control qr-input"
                                           placeholder="Enter QR code..."
                                           autofocus>
                                </div>
                            </div>

                            <div class="col-md-3 d-grid">
                                <button type="submit" class="btn btn-warning btn-checkin">
                                    <i class="fa-solid fa-circle-check"></i> Check-in
                                </button>
                            </div>
                        </div>

                        <div class="mt-3 d-flex flex-wrap gap-2">
                            <button type="button" class="btn btn-outline-light fw-bold" style="border-radius:14px;" onclick="clearInput()">
                                <i class="fa-solid fa-xmark"></i> Clear
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- RESULTS -->
            <div class="panel" id="resultsPanel" style="display: none;">
                <h6 class="fw-bold mb-3">
                    <i class="fa-solid fa-list-check"></i> Recent check-in results
                </h6>
                <div id="resultsList"></div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/jsqr@1.4.0/dist/jsQR.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/quagga/0.12.1/quagga.min.js"></script>

        <script>
                                let currentMode = 'manual';
                                let video = null;
                                let stream = null;
                                let scanningActive = false;
                                let results = [];

                                // Toggle between scan and manual mode
                                function toggleMode(mode) {
                                    currentMode = mode;

                                    if (mode === 'scan') {
                                        document.getElementById('scanMode').style.display = 'block';
                                        document.getElementById('manualMode').style.display = 'none';
                                        document.getElementById('btnScanMode').className = 'btn btn-warning fw-bold flex-fill';
                                        document.getElementById('btnManualMode').className = 'btn btn-outline-light fw-bold flex-fill';
                                        startCamera();
                                    } else {
                                        document.getElementById('scanMode').style.display = 'none';
                                        document.getElementById('manualMode').style.display = 'block';
                                        document.getElementById('btnScanMode').className = 'btn btn-outline-light fw-bold flex-fill';
                                        document.getElementById('btnManualMode').className = 'btn btn-warning fw-bold flex-fill';
                                        stopCamera();
                                        document.getElementById('qrCodeInput').focus();
                                    }
                                }

                                // Start camera for QR scanning
                                async function startCamera() {
                                    video = document.getElementById('qr-video');
                                    const cameraStatus = document.getElementById('cameraStatus');

                                    try {
                                        stream = await navigator.mediaDevices.getUserMedia({
                                            video: {facingMode: 'environment'}
                                        });

                                        video.srcObject = stream;
                                        video.play();

                                        cameraStatus.innerHTML = '<i class="fa-solid fa-circle-check text-success"></i> Camera is ready';

                                        scanningActive = true;
                                        requestAnimationFrame(scanQRCode);
                                    } catch (err) {
                                        console.error('Camera error:', err);
                                        cameraStatus.innerHTML = '<i class="fa-solid fa-triangle-exclamation text-danger"></i> Unable to access the camera. Please allow camera permissions.';
                                    }
                                }

                                // Stop camera
                                function stopCamera() {
                                    scanningActive = false;

                                    if (stream) {
                                        stream.getTracks().forEach(track => track.stop());
                                        stream = null;
                                    }

                                    if (video) {
                                        video.srcObject = null;
                                    }
                                }

                                // Scan QR code from video - IMPROVED VERSION
                                function scanQRCode() {
                                    if (!scanningActive || !video)
                                        return;

                                    const canvas = document.createElement('canvas');
                                    const context = canvas.getContext('2d');

                                    if (video.readyState === video.HAVE_ENOUGH_DATA) {
                                        canvas.width = video.videoWidth;
                                        canvas.height = video.videoHeight;
                                        context.drawImage(video, 0, 0, canvas.width, canvas.height);

                                        const imageData = context.getImageData(0, 0, canvas.width, canvas.height);

                                        // Try jsQR with different options
                                        const options = {
                                            inversionAttempts: "dontInvert",
                                        };

                                        let code = jsQR(imageData.data, imageData.width, imageData.height, options);

                                        // Try with inversion if failed
                                        if (!code) {
                                            options.inversionAttempts = "attemptBoth";
                                            code = jsQR(imageData.data, imageData.width, imageData.height, options);
                                        }

                                        // Try with image enhancement
                                        if (!code) {
                                            enhanceImage(imageData);
                                            code = jsQR(imageData.data, imageData.width, imageData.height, options);
                                        }

                                        if (code) {
                                            handleQRCodeDetected(code.data);
                                            return;
                                        }
                                    }

                                    requestAnimationFrame(scanQRCode);
                                }

                                // Enhance image for better QR detection
                                function enhanceImage(imageData) {
                                    const data = imageData.data;

                                    // Increase contrast
                                    for (let i = 0; i < data.length; i += 4) {
                                        const avg = (data[i] + data[i + 1] + data[i + 2]) / 3;
                                        const contrast = 1.5;

                                        data[i] = ((data[i] - avg) * contrast + avg);
                                        data[i + 1] = ((data[i + 1] - avg) * contrast + avg);
                                        data[i + 2] = ((data[i + 2] - avg) * contrast + avg);
                                    }
                                }

                                // Handle QR code detected
                                function handleQRCodeDetected(qrCode) {
                                    scanningActive = false;

                                    // Visual feedback
                                    const cameraStatus = document.getElementById('cameraStatus');
                                    cameraStatus.innerHTML = '<i class="fa-solid fa-check-circle text-success fa-2x"></i><div class="mt-2 fw-bold">Scanned: ' + qrCode + '</div>';

                                    // Play beep sound (optional)
                                    playBeep();

                                    // Check-in
                                    checkInTicket(qrCode);

                                    // Resume scanning after 2 seconds
                                    setTimeout(() => {
                                        if (currentMode === 'scan') {
                                            cameraStatus.innerHTML = '<i class="fa-solid fa-circle-check text-success"></i> Camera is ready';
                                            scanningActive = true;
                                            requestAnimationFrame(scanQRCode);
                                        }
                                    }, 2000);
                                }

                                // Play beep sound
                                function playBeep() {
                                    const audioContext = new (window.AudioContext || window.webkitAudioContext)();
                                    const oscillator = audioContext.createOscillator();
                                    const gainNode = audioContext.createGain();

                                    oscillator.connect(gainNode);
                                    gainNode.connect(audioContext.destination);

                                    oscillator.frequency.value = 800;
                                    oscillator.type = 'sine';

                                    gainNode.gain.setValueAtTime(0.3, audioContext.currentTime);
                                    gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + 0.1);

                                    oscillator.start(audioContext.currentTime);
                                    oscillator.stop(audioContext.currentTime + 0.1);
                                }

                                // Handle manual form submit
                                function handleManualSubmit(event) {
                                    event.preventDefault();
                                    const qrCode = document.getElementById('qrCodeInput').value.trim();

                                    if (!qrCode) {
                                        addResult('error', 'Please enter a QR code');
                                        return;
                                    }

                                    checkInTicket(qrCode);
                                }

                                // Check-in ticket (simulate API call)
                                function checkInTicket(qrCode) {
                                    // Extract ticket code from full QR data
                                    // Format: #8023TICKET-6021-5022 Duyên Ma Tình Người 10/01/2026 23:34 A4 Nguyễn Đăng Khoa VALID
                                    let ticketCode = qrCode;
                                    let ticketInfo = {};

                                    // Parse QR data
                                    const match = qrCode.match(/#(\d+)(TICKET-\d+-\d+[^\s]*)\s+(.*?)\s+(\d{2}\/\d{2}\/\d{4}\s+\d{2}:\d{2})\s+([A-Z]\d+)\s+(.*?)\s+(VALID|USED|CANCELLED)/);

                                    if (match) {
                                        ticketInfo = {
                                            ticketId: match[1],
                                            ticketCode: match[2],
                                            showName: match[3],
                                            showTime: match[4],
                                            seat: match[5],
                                            customer: match[6],
                                            status: match[7]
                                        };
                                        ticketCode = ticketInfo.ticketCode;
                                    }

                                    // Show loading with parsed info
                                    const displayInfo = ticketInfo.ticketCode
                                            ? `${ticketInfo.ticketCode} - ${ticketInfo.seat} - ${ticketInfo.customer}`
                                                            : qrCode;

                                                    addResult('loading', 'Processing: ' + displayInfo);

                                                    // Simulate API call
                                                    setTimeout(() => {
                                                        // Mock validation based on parsed data
                                                        if (ticketInfo.ticketCode) {
                                                            // Parse show time
                                                            const showTimeParts = ticketInfo.showTime.match(/(\d{2})\/(\d{2})\/(\d{4})\s+(\d{2}):(\d{2})/);
                                                            const showDate = new Date(
                                                                    showTimeParts[3], // year
                                                                    showTimeParts[2] - 1, // month (0-indexed)
                                                                    showTimeParts[1], // day
                                                                    showTimeParts[4], // hour
                                                                    showTimeParts[5]      // minute
                                                                    );

                                                            const now = new Date();
                                                            const diffMs = showDate.getTime() - now.getTime();
                                                            const diffMinutes = diffMs / (1000 * 60);

                                                            // Check status first
                                                            if (ticketInfo.status === 'USED') {
                                                                addResult('error', `✗ Ticket has already been used!
                                <br><small>Ticket: ${ticketInfo.ticketCode}</small>
                                <br><small>Customer: ${ticketInfo.customer} | Seat: ${ticketInfo.seat}</small>`);
                                                            } else if (ticketInfo.status === 'CANCELLED') {
                                                                addResult('error', `✗ Ticket has been cancelled!
                                <br><small>Ticket: ${ticketInfo.ticketCode}</small>
                                <br><small>Customer: ${ticketInfo.customer} | Seat: ${ticketInfo.seat}</small>`);
                                                            } else if (ticketInfo.status === 'VALID') {
                                                                // Check time constraints
                                                                if (diffMinutes > 60) {
                                                                    // Too early (more than 60 minutes before show)
                                                                    const totalSeconds = Math.floor(diffMs / 1000);
                                                                    const seconds = totalSeconds % 60;
                                                                    const totalMinutes = Math.floor(totalSeconds / 60);
                                                                    const minutes = totalMinutes % 60;
                                                                    const totalHours = Math.floor(totalMinutes / 60);
                                                                    const hours = totalHours % 24;
                                                                    const days = Math.floor(totalHours / 24);

                                                                    addResult('error', `✗ It is not check-in time yet!
                                    <br><small>Ticket: ${ticketInfo.ticketCode}</small>
                                    <br><small>Remaining: ${days} day(s) ${hours} hour(s) ${minutes} minute(s) ${seconds} second(s)</small>
                                    <br><small>Showtime: ${ticketInfo.showTime}</small>`);
                                                                } else if (diffMinutes < -30) {
                                                                    // Too late (more than 30 minutes after show)
                                                                    addResult('error', `✗ Check-in time has passed!
                                    <br><small>Ticket: ${ticketInfo.ticketCode}</small>
                                    <br><small>The show started more than 30 minutes ago</small>
                                    <br><small>Showtime: ${ticketInfo.showTime}</small>`);
                                                                } else {
                                                                    // Valid window: 60 minutes before to 30 minutes after
                                                                    addResult('success', `✓ Check-in successful!
                                    <br><small>Ticket: ${ticketInfo.ticketCode}</small>
                                    <br><small>Customer: ${ticketInfo.customer} | Seat: ${ticketInfo.seat}</small>
                                    <br><small>Show: ${ticketInfo.showName} - ${ticketInfo.showTime}</small>`);
                                                                }
                                                            }
                                                        } else {
                                                            addResult('error', '✗ Unable to read ticket information from the QR code: ' + qrCode);
                                                        }

                                                        // Clear input
                                                        document.getElementById('qrCodeInput').value = '';
                                                    }, 800);
                                                }

                                                // Add result to list
                                                function addResult(type, message) {
                                                    const resultsPanel = document.getElementById('resultsPanel');
                                                    const resultsList = document.getElementById('resultsList');

                                                    resultsPanel.style.display = 'block';

                                                    // Remove loading states
                                                    const loadingItems = resultsList.querySelectorAll('.result-loading');
                                                    loadingItems.forEach(item => item.remove());

                                                    const resultDiv = document.createElement('div');
                                                    resultDiv.className = 'result-item';

                                                    if (type === 'success') {
                                                        resultDiv.classList.add('result-success');
                                                        resultDiv.innerHTML = '<i class="fa-solid fa-circle-check text-success"></i> ' + message;
                                                    } else if (type === 'error') {
                                                        resultDiv.classList.add('result-error');
                                                        resultDiv.innerHTML = '<i class="fa-solid fa-circle-xmark text-danger"></i> ' + message;
                                                    } else if (type === 'loading') {
                                                        resultDiv.classList.add('result-loading');
                                                        resultDiv.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> ' + message;
                                                    }

                                                    resultsList.insertBefore(resultDiv, resultsList.firstChild);

                                                    // Keep only last 5 results
                                                    while (resultsList.children.length > 5) {
                                                        resultsList.removeChild(resultsList.lastChild);
                                                    }
                                                }

                                                // Clear input
                                                function clearInput() {
                                                    document.getElementById('qrCodeInput').value = '';
                                                    document.getElementById('qrCodeInput').focus();
                                                }

                                                // Initialize
                                                document.getElementById('qrCodeInput').focus();
        </script>
    </body>
</html>
