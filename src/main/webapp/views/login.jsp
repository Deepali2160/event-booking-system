<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - Login to Your Account</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0a0a2a 0%, #1a1a4a 50%, #2a1a5a 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated background orbs */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.4;
            z-index: 0;
            pointer-events: none;
        }
        .orb-1 {
            width: 400px;
            height: 400px;
            background: #a855f7;
            top: -100px;
            left: -100px;
            animation: floatOrb 8s ease-in-out infinite;
        }
        .orb-2 {
            width: 500px;
            height: 500px;
            background: #ec4899;
            bottom: -150px;
            right: -100px;
            animation: floatOrb 10s ease-in-out infinite reverse;
        }
        .orb-3 {
            width: 300px;
            height: 300px;
            background: #06b6d4;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            opacity: 0.15;
        }

        @keyframes floatOrb {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(30px, 30px); }
        }

        /* Main container */
        .login-container {
            position: relative;
            z-index: 2;
            width: 100%;
            max-width: 480px;
            margin: 20px;
            animation: fadeInUp 0.6s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Glass card */
        .login-card {
            background: rgba(20, 20, 60, 0.45);
            backdrop-filter: blur(20px);
            border-radius: 32px;
            padding: 48px 40px;
            border: 1px solid rgba(255, 255, 255, 0.12);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5), 0 0 0 1px rgba(255, 255, 255, 0.05) inset;
            transition: all 0.3s ease;
        }

        .login-card:hover {
            border-color: rgba(168, 85, 247, 0.3);
            box-shadow: 0 30px 60px -15px rgba(0, 0, 0, 0.6);
        }

        /* Logo */
        .logo {
            text-align: center;
            margin-bottom: 32px;
        }

        .logo-icon {
            font-size: 48px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 12px;
        }

        .logo h1 {
            font-size: 28px;
            font-weight: 700;
            background: linear-gradient(135deg, #ffffff, #c084fc);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        .logo p {
            color: #94a3b8;
            font-size: 14px;
            margin-top: 8px;
        }

        /* Welcome text */
        .welcome-text {
            text-align: center;
            margin-bottom: 32px;
        }

        .welcome-text h2 {
            color: white;
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .welcome-text p {
            color: #94a3b8;
            font-size: 14px;
        }

        /* Input groups */
        .input-group {
            margin-bottom: 24px;
            position: relative;
        }

        .input-group label {
            display: block;
            color: #cbd5e1;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .input-group i {
            position: absolute;
            left: 16px;
            bottom: 16px;
            color: #a855f7;
            font-size: 18px;
        }

        .input-group input {
            width: 100%;
            padding: 14px 16px 14px 48px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 16px;
            font-size: 16px;
            color: white;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
        }

        .input-group input:focus {
            outline: none;
            border-color: #a855f7;
            background: rgba(168, 85, 247, 0.1);
            box-shadow: 0 0 0 3px rgba(168, 85, 247, 0.1);
        }

        .input-group input::placeholder {
            color: rgba(255, 255, 255, 0.3);
        }

        /* Options row */
        .options-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            font-size: 14px;
        }

        .checkbox {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #94a3b8;
            cursor: pointer;
        }

        .checkbox input {
            width: 16px;
            height: 16px;
            cursor: pointer;
            accent-color: #a855f7;
        }

        .forgot-link {
            color: #a855f7;
            text-decoration: none;
            transition: color 0.2s;
            font-weight: 500;
        }

        .forgot-link:hover {
            color: #c084fc;
            text-decoration: underline;
        }

        /* Error message */
        .error-message {
            background: rgba(239, 68, 68, 0.15);
            border-left: 3px solid #ef4444;
            padding: 12px 16px;
            border-radius: 12px;
            margin-bottom: 24px;
            display: none;
            align-items: center;
            gap: 10px;
            color: #fecaca;
            font-size: 14px;
        }

        .error-message.show {
            display: flex;
        }

        .error-message i {
            font-size: 18px;
        }

        /* Login button */
        .login-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border: none;
            border-radius: 16px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
            margin-bottom: 24px;
            position: relative;
            overflow: hidden;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4);
        }

        .login-btn:active {
            transform: translateY(0);
        }

        .login-btn.loading {
            opacity: 0.7;
            cursor: not-allowed;
        }

        .login-btn.loading::after {
            content: '';
            position: absolute;
            width: 20px;
            height: 20px;
            top: 50%;
            right: 20px;
            transform: translateY(-50%);
            border: 2px solid white;
            border-top-color: transparent;
            border-radius: 50%;
            animation: spin 0.6s linear infinite;
        }

        @keyframes spin {
            to { transform: translateY(-50%) rotate(360deg); }
        }

        /* Divider */
        .divider {
            text-align: center;
            position: relative;
            margin: 24px 0;
        }

        .divider::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            width: 100%;
            height: 1px;
            background: rgba(255, 255, 255, 0.1);
        }

        .divider span {
            background: transparent;
            padding: 0 16px;
            position: relative;
            z-index: 1;
            color: #94a3b8;
            font-size: 13px;
            background: rgba(20, 20, 60, 0.9);
        }

        /* Social buttons */
        .social-buttons {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 28px;
        }

        .social-btn {
            padding: 10px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            color: white;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .social-btn:hover {
            background: rgba(255, 255, 255, 0.1);
            transform: translateY(-2px);
        }

        .social-btn i {
            font-size: 18px;
        }

        /* Sign up link */
        .signup-link {
            text-align: center;
            color: #94a3b8;
            font-size: 14px;
        }

        .signup-link a {
            color: #a855f7;
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
            transition: color 0.2s;
        }

        .signup-link a:hover {
            color: #c084fc;
            text-decoration: underline;
        }

        /* Back to home */
        .back-home {
            text-align: center;
            margin-top: 20px;
        }

        .back-home a {
            color: #94a3b8;
            text-decoration: none;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: color 0.2s;
        }

        .back-home a:hover {
            color: #a855f7;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 32px 24px;
            }
            .social-buttons {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>

    <div class="login-container">
        <div class="login-card">
            <div class="logo">
                <div class="logo-icon">
                    <i class="fas fa-calendar-star"></i>
                </div>
                <h1>EventSphere</h1>
                <p>Event Booking & Management System</p>
            </div>

            <div class="welcome-text">
                <h2>Welcome back!</h2>
                <p>Log in to manage your events</p>
            </div>

            <!-- Error Message Display -->
            <div class="error-message" id="errorMessage">
                <i class="fas fa-exclamation-circle"></i>
                <span id="errorText">Invalid username or password</span>
            </div>

            <!-- Login Form - YOUR ORIGINAL FORM ACTION PRESERVED -->
            <form action="${pageContext.request.contextPath}/login" method="post" id="loginForm">
                <div class="input-group">
                    <label for="username">Username or Email</label>
                    <i class="fas fa-user"></i>
                    <input type="text" id="username" name="username" placeholder="Enter your username" required autocomplete="username">
                </div>

                <div class="input-group">
                    <label for="password">Password</label>
                    <i class="fas fa-lock"></i>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required autocomplete="current-password">
                </div>

                <div class="options-row">
                    <label class="checkbox">
                        <input type="checkbox" id="rememberMe"> Remember me
                    </label>
                    <a href="#" class="forgot-link">Forgot password?</a>
                </div>

                <button type="submit" class="login-btn" id="loginBtn">
                    <i class="fas fa-arrow-right-to-bracket" style="margin-right: 8px;"></i>
                    Sign In
                </button>
            </form>

            <div class="divider">
                <span>Or continue with</span>
            </div>

            <div class="social-buttons">
                <button class="social-btn" onclick="socialLogin('google')">
                    <i class="fab fa-google"></i> Google
                </button>
                <button class="social-btn" onclick="socialLogin('github')">
                    <i class="fab fa-github"></i> GitHub
                </button>
            </div>

            <div class="signup-link">
                Don't have an account?
                <a href="${pageContext.request.contextPath}/views/register.jsp">Create account</a>
            </div>

            <div class="back-home">
                <a href="${pageContext.request.contextPath}/">
                    <i class="fas fa-arrow-left"></i> Back to Home
                </a>
            </div>
        </div>
    </div>

    <script>
        // Get context path from JSP
        var contextPath = "<%= request.getContextPath() %>";

        // Handle form submission with loading state
        var loginForm = document.getElementById('loginForm');
        var loginBtn = document.getElementById('loginBtn');
        var errorMessageDiv = document.getElementById('errorMessage');
        var errorTextSpan = document.getElementById('errorText');

        // Check for error parameter in URL (from backend redirect)
        var urlParams = new URLSearchParams(window.location.search);
        var error = urlParams.get('error');
        if (error) {
            if (error === 'invalid') {
                showError('Invalid username or password. Please try again.');
            } else if (error === 'empty') {
                showError('Please enter both username and password.');
            } else if (error === 'blocked') {
                showError('Your account has been temporarily locked. Please try again later.');
            } else {
                showError('Login failed. Please check your credentials.');
            }
        }

        // Add loading effect on form submit
        if (loginForm) {
            loginForm.addEventListener('submit', function(e) {
                var username = document.getElementById('username').value.trim();
                var password = document.getElementById('password').value.trim();

                // Client-side validation
                if (!username || !password) {
                    e.preventDefault();
                    showError('Please enter both username and password.');
                    return;
                }

                // Show loading state
                loginBtn.classList.add('loading');
                loginBtn.innerHTML = '<i class="fas fa-spinner fa-spin" style="margin-right: 8px;"></i> Signing in...';

                // Remember me functionality - store in localStorage
                var rememberMe = document.getElementById('rememberMe').checked;
                if (rememberMe) {
                    localStorage.setItem('rememberedUsername', username);
                } else {
                    localStorage.removeItem('rememberedUsername');
                }

                // Form will submit normally to your backend
            });
        }

        // Auto-fill remembered username
        var rememberedUsername = localStorage.getItem('rememberedUsername');
        if (rememberedUsername) {
            var usernameField = document.getElementById('username');
            if (usernameField) {
                usernameField.value = rememberedUsername;
                document.getElementById('rememberMe').checked = true;
            }
        }

        // Function to show error message
        function showError(message) {
            errorTextSpan.innerText = message;
            errorMessageDiv.classList.add('show');

            // Auto-hide after 5 seconds
            setTimeout(function() {
                errorMessageDiv.classList.remove('show');
            }, 5000);
        }

        // Function to hide error when user starts typing
        function hideErrorOnType() {
            var usernameInput = document.getElementById('username');
            var passwordInput = document.getElementById('password');

            if (usernameInput) {
                usernameInput.addEventListener('input', function() {
                    errorMessageDiv.classList.remove('show');
                });
            }
            if (passwordInput) {
                passwordInput.addEventListener('input', function() {
                    errorMessageDiv.classList.remove('show');
                });
            }
        }

        hideErrorOnType();

        // Social login placeholder (integrate with your backend)
        function socialLogin(provider) {
            showError(provider.charAt(0).toUpperCase() + provider.slice(1) + ' login coming soon!');
            // Uncomment below when you implement OAuth
            // window.location.href = contextPath + '/oauth2/authorization/' + provider;
        }

        // Forgot password handler
        var forgotLink = document.querySelector('.forgot-link');
        if (forgotLink) {
            forgotLink.addEventListener('click', function(e) {
                e.preventDefault();
                showError('Password reset link will be sent to your email. Feature coming soon!');
            });
        }

        // Enter key submission
        document.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                var activeElement = document.activeElement;
                if (activeElement && (activeElement.id === 'username' || activeElement.id === 'password')) {
                    loginForm.dispatchEvent(new Event('submit'));
                }
            }
        });

        console.log("EventSphere Login Page Loaded - Backend endpoint: " + contextPath + "/login");
    </script>
</body>
</html>