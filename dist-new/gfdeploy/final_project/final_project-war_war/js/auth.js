// auth.js - fixed i18n + ctx + safe bindings (MATCH header.jsp window.I18N.auth + window.I18N.common)
(function () {
    // ctx lấy từ header.jsp: window.CTX = "${pageContext.request.contextPath}";
    const ctx = window.CTX || "";
    // i18n getter: đọc theo dạng window.I18N.xxx.yyy
    // Nếu thiếu key: trả về fallback + warn để dễ debug
    function i18n(path, fallback = "") {
        try {
            const parts = (path || "").split(".");
            let cur = window.I18N;
            for (const p of parts) {
                if (!cur || typeof cur !== "object") {
                    console.warn("[i18n] Missing root for:", path);
                    return fallback;
                }
                cur = cur[p];
            }
            if (typeof cur === "string" && cur.trim() !== "")
                return cur;
            console.warn("[i18n] Missing key or empty value:", path);
        } catch (e) {
            console.warn("[i18n] Error reading key:", path, e);
        }
        return fallback;
    }

    // ============================
    // MODAL FUNCTIONS (global)
    // ============================
    window.openLoginModal = function () {
        const modal = document.getElementById("authModal");
        const login = document.getElementById("loginForm");
        const reg = document.getElementById("registerForm");
        const form = document.getElementById("loginFormElement");

        if (!modal || !login || !reg)
            return;

        modal.style.display = "flex";
        login.style.display = "block";
        reg.style.display = "none";

        if (form)
            form.reset();
        const emailErr = document.getElementById("loginEmailError");
        const passErr = document.getElementById("loginPasswordError");
        if (emailErr)
            emailErr.textContent = "";
        if (passErr)
            passErr.textContent = "";
    };

    window.openRegisterModal = function () {
        const modal = document.getElementById("authModal");
        const login = document.getElementById("loginForm");
        const reg = document.getElementById("registerForm");
        const form = document.getElementById("registerFormElement");

        if (!modal || !login || !reg)
            return;

        modal.style.display = "flex";
        login.style.display = "none";
        reg.style.display = "block";

        if (form)
            form.reset();
        const e1 = document.getElementById("registerFullNameError");
        const e2 = document.getElementById("registerEmailError");
        const e3 = document.getElementById("registerPasswordError");
        const e4 = document.getElementById("registerSuccessMessage");
        if (e1)
            e1.textContent = "";
        if (e2)
            e2.textContent = "";
        if (e3)
            e3.textContent = "";
        if (e4)
            e4.textContent = "";
    };

    window.closeAuthModal = function () {
        const modal = document.getElementById("authModal");
        if (modal)
            modal.style.display = "none";

        const lf = document.getElementById("loginFormElement");
        const rf = document.getElementById("registerFormElement");
        if (lf)
            lf.reset();
        if (rf)
            rf.reset();
    };

    window.openForgotPasswordModal = function () {
        const m = document.getElementById("forgotPasswordModal");
        if (!m)
            return;

        m.style.display = "flex";

        const form = document.getElementById("forgotPasswordForm");
        if (form)
            form.reset();

        const e1 = document.getElementById("forgotEmailError");
        const e2 = document.getElementById("forgotNewPasswordError");
        const e3 = document.getElementById("forgotConfirmPasswordError");
        const e4 = document.getElementById("forgotSuccessMessage");
        if (e1)
            e1.textContent = "";
        if (e2)
            e2.textContent = "";
        if (e3)
            e3.textContent = "";
        if (e4)
            e4.textContent = "";
    };

    window.closeForgotPasswordModal = function () {
        const m = document.getElementById("forgotPasswordModal");
        if (m)
            m.style.display = "none";
    };

    // ============================
    // Bind handlers (safe)
    // ============================
    function bindHandlers() {
        // ----------------------------
        // LOGIN SUBMIT
        // ----------------------------
        const loginFormEl = document.getElementById("loginFormElement");
        if (loginFormEl && !loginFormEl.dataset.bound) {
            loginFormEl.dataset.bound = "1";

            loginFormEl.addEventListener("submit", async function (e) {
                e.preventDefault();

                const form = this;
                const email = (form.email?.value || "").trim();
                const password = (form.password?.value || "").trim();

                const emailErrEl = document.getElementById("loginEmailError");
                const passErrEl = document.getElementById("loginPasswordError");
                if (emailErrEl)
                    emailErrEl.textContent = "";
                if (passErrEl)
                    passErrEl.textContent = "";

                // ✅ MATCH header.jsp
                const MSG = {
                    emailRequired: i18n("auth.requiredEmail", "Vui lòng nhập email!"),
                    emailInvalid: i18n("auth.invalidEmail", "Email không hợp lệ!"),
                    passRequired: i18n("auth.requiredPassword", "Vui lòng nhập mật khẩu!"),
                    invalidCreds: i18n("auth.invalidCredentials", "Email hoặc mật khẩu không đúng!"),
                    loginFailed: i18n("auth.loginFailed", "Đăng nhập thất bại!"),
                    systemError: i18n("common.systemError", "Có lỗi hệ thống, vui lòng thử lại!")
                };

                let valid = true;
                const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

                if (!email) {
                    if (emailErrEl)
                        emailErrEl.textContent = MSG.emailRequired;
                    valid = false;
                } else if (!emailPattern.test(email)) {
                    if (emailErrEl)
                        emailErrEl.textContent = MSG.emailInvalid;
                    form.email.value = "";
                    valid = false;
                }

                if (!password) {
                    if (passErrEl)
                        passErrEl.textContent = MSG.passRequired;
                    form.password.value = "";
                    valid = false;
                }

                if (!valid)
                    return;

                try {
                    const res = await fetch(ctx + "/login", {
                        method: "POST",
                        headers: {"Content-Type": "application/x-www-form-urlencoded"},
                        body: `email=${encodeURIComponent(email)}&password=${encodeURIComponent(password)}`
                    });

                    const ct = res.headers.get("content-type") || "";
                    if (!ct.includes("application/json"))
                        throw new Error("Non-JSON response");

                    const data = await res.json();

                    if (!data.success) {
                        // Server trả messageKey thì map về message i18n của client
                        if (data.messageKey) {
                            const map = {
                                "login.err.invalidCredentials": MSG.invalidCreds,
                                "login.err.failed": MSG.loginFailed,
                                "common.err.system": MSG.systemError
                            };
                            if (passErrEl)
                                passErrEl.textContent = map[data.messageKey] || (data.message || MSG.loginFailed);
                        } else {
                            if (passErrEl)
                                passErrEl.textContent = data.message || MSG.loginFailed;
                        }
                        return;
                    }

                    // success
                    if (data.role === "ADMIN") {
                        window.location.href = ctx + "/admin/dashboard";
                    } else {
                        window.closeAuthModal();
                        if (data.redirectUrl)
                            window.location.href = data.redirectUrl;
                        else
                            location.reload();
                    }
                } catch (err) {
                    console.error(err);
                    if (passErrEl)
                        passErrEl.textContent = MSG.systemError;
                }
            });
        }

        // ----------------------------
        // REGISTER SUBMIT
        // ----------------------------
        const registerFormEl = document.getElementById("registerFormElement");
        if (registerFormEl && !registerFormEl.dataset.bound) {
            registerFormEl.dataset.bound = "1";

            registerFormEl.addEventListener("submit", async function (e) {
                e.preventDefault();

                const form = this;
                const fullName = (form.fullName?.value || "").trim();
                const email = (form.email?.value || "").trim();
                const password = (form.password?.value || "").trim();

                const fullNameErrEl = document.getElementById("registerFullNameError");
                const emailErrEl = document.getElementById("registerEmailError");
                const passErrEl = document.getElementById("registerPasswordError");
                const successEl = document.getElementById("registerSuccessMessage");

                if (fullNameErrEl)
                    fullNameErrEl.textContent = "";
                if (emailErrEl)
                    emailErrEl.textContent = "";
                if (passErrEl)
                    passErrEl.textContent = "";
                if (successEl)
                    successEl.textContent = "";

                // ✅ MATCH header.jsp
                const MSG = {
                    fullNameRequired: i18n("auth.requiredFullName", "Vui lòng nhập họ tên!"),
                    emailRequired: i18n("auth.requiredEmail", "Vui lòng nhập email!"),
                    emailInvalid: i18n("auth.invalidEmail", "Email không hợp lệ!"),
                    passRequired: i18n("auth.requiredPassword", "Vui lòng nhập mật khẩu!"),
                    emailExists: i18n("auth.emailExists", "Email đã tồn tại!"),
                    registerFailed: i18n("auth.registerFailed", "Đăng ký thất bại!"),
                    registerSuccess: i18n("auth.registerSuccess", "Đăng ký thành công!"),
                    systemError: i18n("common.systemError", "Có lỗi hệ thống, vui lòng thử lại!")
                };

                let valid = true;
                const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

                if (!fullName) {
                    if (fullNameErrEl)
                        fullNameErrEl.textContent = MSG.fullNameRequired;
                    valid = false;
                }
                if (!email) {
                    if (emailErrEl)
                        emailErrEl.textContent = MSG.emailRequired;
                    valid = false;
                } else if (!emailPattern.test(email)) {
                    if (emailErrEl)
                        emailErrEl.textContent = MSG.emailInvalid;
                    valid = false;
                }
                if (!password) {
                    if (passErrEl)
                        passErrEl.textContent = MSG.passRequired;
                    valid = false;
                }
                if (!valid)
                    return;

                try {
                    const res = await fetch(ctx + "/register", {
                        method: "POST",
                        headers: {"Content-Type": "application/x-www-form-urlencoded"},
                        body: `fullName=${encodeURIComponent(fullName)}&email=${encodeURIComponent(email)}&password=${encodeURIComponent(password)}`
                    });

                    const ct = res.headers.get("content-type") || "";
                    if (!ct.includes("application/json"))
                        throw new Error("Non-JSON response");

                    const data = await res.json();

                    if (!data.success) {
                        if (data.messageKey) {
                            const map = {
                                "register.err.fullNameRequired": MSG.fullNameRequired,
                                "register.err.emailRequired": MSG.emailRequired,
                                "register.err.emailInvalid": MSG.emailInvalid,
                                "register.err.passwordRequired": MSG.passRequired,
                                "register.err.emailExists": MSG.emailExists,
                                "register.err.failed": MSG.registerFailed,
                                "common.err.system": MSG.systemError
                            };
                            if (passErrEl)
                                passErrEl.textContent = map[data.messageKey] || (data.message || MSG.registerFailed);
                        } else {
                            if (passErrEl)
                                passErrEl.textContent = data.message || MSG.registerFailed;
                        }
                        return;
                    }

                    if (successEl) {
                        // Ưu tiên messageKey → i18n client
                        if (data.messageKey) {
                            successEl.textContent = MSG.registerSuccess;
                        } else {
                            successEl.textContent = MSG.registerSuccess;
                        }
                    }

                } catch (err) {
                    console.error(err);
                    if (passErrEl)
                        passErrEl.textContent = MSG.systemError;
                }
            });
        }

        // ----------------------------
        // FORGOT PASSWORD SUBMIT
        // ----------------------------
        const forgotFormEl = document.getElementById("forgotPasswordForm");
        if (forgotFormEl && !forgotFormEl.dataset.bound) {
            forgotFormEl.dataset.bound = "1";

            forgotFormEl.addEventListener("submit", async function (e) {
                e.preventDefault();

                const form = this;
                const email = (form.email?.value || "").trim();
                const newPassword = (form.newPassword?.value || "").trim();
                const confirmPassword = (form.confirmPassword?.value || "").trim();

                const emailErrEl = document.getElementById("forgotEmailError");
                const newPassErrEl = document.getElementById("forgotNewPasswordError");
                const confErrEl = document.getElementById("forgotConfirmPasswordError");
                const successEl = document.getElementById("forgotSuccessMessage");

                if (emailErrEl)
                    emailErrEl.textContent = "";
                if (newPassErrEl)
                    newPassErrEl.textContent = "";
                if (confErrEl)
                    confErrEl.textContent = "";
                if (successEl)
                    successEl.textContent = "";

                // ✅ MATCH header.jsp
                const MSG = {
                    emailRequired: i18n("auth.requiredEmail", "Vui lòng nhập email!"),
                    newPassRequired: i18n("auth.requiredNewPassword", "Vui lòng nhập mật khẩu mới!"),
                    confirmRequired: i18n("auth.requiredConfirmPassword", "Vui lòng xác nhận mật khẩu!"),
                    notMatch: i18n("auth.passwordNotMatch", "Mật khẩu xác nhận không khớp!"),
                    emailNotFound: i18n("auth.emailNotFound", "Email không tồn tại!"),
                    failed: i18n("auth.forgotFailed", "Yêu cầu thất bại!"),
                    success: i18n("auth.forgotSuccess", "Cập nhật mật khẩu thành công!"),
                    systemError: i18n("common.systemError", "Có lỗi hệ thống, vui lòng thử lại!")
                };

                let valid = true;
                if (!email) {
                    if (emailErrEl)
                        emailErrEl.textContent = MSG.emailRequired;
                    valid = false;
                }
                if (!newPassword) {
                    if (newPassErrEl)
                        newPassErrEl.textContent = MSG.newPassRequired;
                    valid = false;
                }
                if (!confirmPassword) {
                    if (confErrEl)
                        confErrEl.textContent = MSG.confirmRequired;
                    valid = false;
                }
                if (newPassword && confirmPassword && newPassword !== confirmPassword) {
                    if (confErrEl)
                        confErrEl.textContent = MSG.notMatch;
                    valid = false;
                }
                if (!valid)
                    return;

                try {
                    const res = await fetch(ctx + "/reset-password", {
                        method: "POST",
                        headers: {"Content-Type": "application/x-www-form-urlencoded"},
                        body: `email=${encodeURIComponent(email)}&newPassword=${encodeURIComponent(newPassword)}&confirmPassword=${encodeURIComponent(confirmPassword)}`
                    });

                    const ct = res.headers.get("content-type") || "";
                    if (!ct.includes("application/json"))
                        throw new Error("Non-JSON response");

                    const data = await res.json();

                    if (!data.success) {
                        if (data.messageKey) {
                            const map = {
                                "forgot.err.emailRequired": MSG.emailRequired,
                                "forgot.err.newPasswordRequired": MSG.newPassRequired,
                                "forgot.err.confirmPasswordRequired": MSG.confirmRequired,
                                "forgot.err.emailNotFound": MSG.emailNotFound,
                                "forgot.err.passwordNotMatch": MSG.notMatch,
                                "forgot.err.failed": MSG.failed,
                                "common.err.system": MSG.systemError
                            };

                            const k = data.messageKey || "";
                            if (k.includes("email")) {
                                if (emailErrEl)
                                    emailErrEl.textContent = map[k] || (data.message || MSG.failed);
                            } else if (k.includes("newPassword")) {
                                if (newPassErrEl)
                                    newPassErrEl.textContent = map[k] || (data.message || MSG.failed);
                            } else {
                                if (confErrEl)
                                    confErrEl.textContent = map[k] || (data.message || MSG.failed);
                            }
                        } else {
                            if (confErrEl)
                                confErrEl.textContent = data.message || MSG.failed;
                        }
                        return;
                    }

                    if (successEl)
                        successEl.textContent = data.message || MSG.success;
                    form.reset();
                } catch (err) {
                    console.error(err);
                    if (confErrEl)
                        confErrEl.textContent = MSG.systemError;
                }
            });
        }
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", bindHandlers);
    } else {
        bindHandlers();
    }
})();
