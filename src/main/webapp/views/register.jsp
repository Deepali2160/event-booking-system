<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - Create Your Account</title>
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
            padding: 20px;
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
        .register-container {
            position: relative;
            z-index: 2;
            width: 100%;
            max-width: 520px;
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
        .register-card {
            background: rgba(20, 20, 60, 0.45);
            backdrop-filter: blur(20px);
            border-radius: 32px;
            padding: 48px 40px;
            border: 1px solid rgba(255, 255, 255, 0.12);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5), 0 0 0 1px rgba(255, 255, 255, 0.05) inset;
            transition: all 0.3s ease;
        }

        .register-card:hover {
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
            transition: color 0.3s;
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

        .input-group input:focus + i {
            color: #c084fc;
        }

        .input-group input::placeholder {
            color: rgba(255, 255, 255, 0.3);
        }

        .input-group input.error {
            border-color: #ef4444;
            background: rgba(239, 68, 68, 0.1);
        }

        .input-group .error-text {
            color: #ef4444;
            font-size: 12px;
            margin-top: 6px;
            display: none;
        }

        .input-group .error-text.show {
            display: block;
        }

        /* Password strength meter */
        .password-strength {
            margin-top: 8px;
        }

        .strength-bars {
            display: flex;
            gap: 8px;
            margin-bottom: 8px;
        }

        .strength-bar {
            flex: 1;
            height: 4px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 4px;
            transition: all 0.3s;
        }

        .strength-bar.weak {
            background: #ef4444;
        }

        .strength-bar.medium {
            background: #f59e0b;
        }

        .strength-bar.strong {
            background: #10b981;
        }

        .strength-text {
            font-size: 12px;
            color: #94a3b8;
        }

        .strength-text.weak { color: #ef4444; }
        .strength-text.medium { color: #f59e0b; }
        .strength-text.strong { color: #10b981; }

        /* Terms and conditions */
        .terms {
            margin: 24px 0;
        }

        .checkbox-label {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            cursor: pointer;
            color: #94a3b8;
            font-size: 13px;
        }

        .checkbox-label input {
            width: 18px;
            height: 18px;
            margin-top: 2px;
            cursor: pointer;
            accent-color: #a855f7;
        }

        .checkbox-label a {
            color: #a855f7;
            text-decoration: none;
        }

        .checkbox-label a:hover {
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

        .success-message {
            background: rgba(16, 185, 129, 0.15);
            border-left: 3px solid #10b981;
            padding: 12px 16px;
            border-radius: 12px;
            margin-bottom: 24px;
            display: none;
            align-items: center;
            gap: 10px;
            color: #a7f3d0;
            font-size: 14px;
        }

        .success-message.show {
            display: flex;
        }

        /* Register button */
        .register-btn {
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

        .register-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4);
        }

        .register-btn:active {
            transform: translateY(0);
        }

        .register-btn.loading {
            opacity: 0.7;
            cursor: not-allowed;
        }

        .register-btn.loading::after {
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

        /* Login link */
        .login-link {
            text-align: center;
            color: #94a3b8;
            font-size: 14px;
        }

        .login-link a {
            color: #a855f7;
            text-decoration: none;
            font-weight: 600;
            margin-left: 5px;
            transition: color 0.2s;
        }

        .login-link a:hover {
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
            .register-card {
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

    <div class="register-container">
        <div class="register-card">
            <div class="logo">
                <div class="logo-icon">
                    <i class="fas fa-calendar-star"></i>
                </div>
                <h1>EventSphere</h1>
                <p>Event Booking & Management System</p>
            </div>

            <div class="welcome-text">
                <h2>Create your account</h2>
                <p>Join thousands of event organizers</p>
            </div>

            <!-- Error Message Display -->
            <div class="error-message" id="errorMessage">
                <i class="fas fa-exclamation-circle"></i>
                <span id="errorText">Registration failed</span>
            </div>

            <!-- Success Message Display -->
            <div class="success-message" id="successMessage">
                <i class="fas fa-check-circle"></i>
                <span id="successText">Account created successfully!</span>
            </div>

            <!-- Registration Form - YOUR ORIGINAL FORM ACTION PRESERVED -->
            <form action="${pageContext.request.contextPath}/register" method="post" id="registerForm">
                <div class="input-group">
                    <label for="name">Full Name</label>
                    <i class="fas fa-user"></i>
                    <input type="text" id="name" name="name" placeholder="Enter your full name" required autocomplete="name">
                    <div class="error-text" id="nameError">Please enter your full name</div>
                </div>

                <div class="input-group">
                    <label for="email">Email Address</label>
                    <i class="fas fa-envelope"></i>
                    <input type="email" id="email" name="email" placeholder="Enter your email" required autocomplete="email">
                    <div class="error-text" id="emailError">Please enter a valid email address</div>
                </div>

                <div class="input-group">
                    <label for="password">Password</label>
                    <i class="fas fa-lock"></i>
                    <input type="password" id="password" name="password" placeholder="Create a strong password" required autocomplete="new-password">
                    <div class="error-text" id="passwordError">Password must be at least 8 characters</div>
                </div>

                <!-- Password strength meter -->
                <div class="password-strength" id="passwordStrength">
                    <div class="strength-bars">
                        <div class="strength-bar" id="bar1"></div>
                        <div class="strength-bar" id="bar2"></div>
                        <div class="strength-bar" id="bar3"></div>
                    </div>
                    <div class="strength-text" id="strengthText">Enter a password</div>
                </div>

                <div class="input-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <i class="fas fa-check-circle"></i>
                    <input type="password" id="confirmPassword" placeholder="Confirm your password" required>
                    <div class="error-text" id="confirmError">Passwords do not match</div>
                </div>

                <div class="terms">
                    <label class="checkbox-label">
                        <input type="checkbox" id="termsCheckbox" required>
                        <span>I agree to the <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a></span>
                    </label>
                </div>

                <button type="submit" class="register-btn" id="registerBtn">
                    <i class="fas fa-user-plus" style="margin-right: 8px;"></i>
                    Create Account
                </button>
            </form>

            <div class="divider">
                <span>Or sign up with</span>
            </div>

            <div class="social-buttons">
                <button class="social-btn" onclick="socialRegister('google')">
                    <i class="fab fa-google"></i> Google
                </button>
                <button class="social-btn" onclick="socialRegister('github')">
                    <i class="fab fa-github"></i> GitHub
                </button>
            </div>

            <div class="login-link">
                Already have an account?
                <a href="${pageContext.request.contextPath}/views/login.jsp">Sign in</a>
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

        // Get form elements
        var registerForm = document.getElementById('registerForm');
        var registerBtn = document.getElementById('registerBtn');
        var nameInput = document.getElementById('name');
        var emailInput = document.getElementById('email');
        var passwordInput = document.getElementById('password');
        var confirmInput = document.getElementById('confirmPassword');
        var termsCheckbox = document.getElementById('termsCheckbox');

        var errorMessageDiv = document.getElementById('errorMessage');
        var errorTextSpan = document.getElementById('errorText');
        var successMessageDiv = document.getElementById('successMessage');
        var successTextSpan = document.getElementById('successText');

        // Check for URL parameters (from backend redirect)
        var urlParams = new URLSearchParams(window.location.search);
        var error = urlParams.get('error');
        var success = urlParams.get('success');

        if (error) {
            if (error === 'exists') {
                showError('Email already registered. Please use a different email or login.');
            } else if (error === 'invalid') {
                showError('Invalid registration details. Please check your information.');
            } else if (error === 'password') {
                showError('Password does not meet security requirements.');
            } else {
                showError('Registration failed. Please try again.');
            }
        }

        if (success === 'true') {
            showSuccess('Account created successfully! Redirecting to login...');
            setTimeout(function() {
                window.location.href = contextPath + '/views/login.jsp';
            }, 3000);
        }

        // Real-time validation
        function validateName() {
            var name = nameInput.value.trim();
            var nameError = document.getElementById('nameError');
            if (name.length < 2) {
                nameInput.classList.add('error');
                nameError.classList.add('show');
                return false;
            } else {
                nameInput.classList.remove('error');
                nameError.classList.remove('show');
                return true;
            }
        }

        function validateEmail() {
            var email = emailInput.value.trim();
            var emailError = document.getElementById('emailError');
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                emailInput.classList.add('error');
                emailError.classList.add('show');
                return false;
            } else {
                emailInput.classList.remove('error');
                emailError.classList.remove('show');
                return true;
            }
        }

        // Password strength checker
        function checkPasswordStrength(password) {
            let strength = 0;
            if (password.length >= 8) strength++;
            if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
            if (password.match(/[0-9]/)) strength++;
            if (password.match(/[^a-zA-Z0-9]/)) strength++;

            var bars = [document.getElementById('bar1'), document.getElementById('bar2'), document.getElementById('bar3')];
            var strengthText = document.getElementById('strengthText');

            // Reset bars
            bars.forEach(bar => {
                bar.className = 'strength-bar';
            });

            if (password.length === 0) {
                strengthText.textContent = 'Enter a password';
                strengthText.className = 'strength-text';
                return 0;
            }

            if (strength <= 2) {
                bars[0].classList.add('weak');
                strengthText.textContent = 'Weak password';
                strengthText.className = 'strength-text weak';
                return 1;
            } else if (strength === 3) {
                bars[0].classList.add('medium');
                bars[1].classList.add('medium');
                strengthText.textContent = 'Medium password';
                strengthText.className = 'strength-text medium';
                return 2;
            } else {
                bars[0].classList.add('strong');
                bars[1].classList.add('strong');
                bars[2].classList.add('strong');
                strengthText.textContent = 'Strong password';
                strengthText.className = 'strength-text strong';
                return 3;
            }
        }

        function validatePassword() {
            var password = passwordInput.value;
            var passwordError = document.getElementById('passwordError');
            var strength = checkPasswordStrength(password);

            if (password.length < 8) {
                passwordInput.classList.add('error');
                passwordError.classList.add('show');
                return false;
            } else {
                passwordInput.classList.remove('error');
                passwordError.classList.remove('show');
                return true;
            }
        }

        function validateConfirm() {
            var password = passwordInput.value;
            var confirm = confirmInput.value;
            var confirmError = document.getElementById('confirmError');

            if (password !== confirm) {
                confirmInput.classList.add('error');
                confirmError.classList.add('show');
                return false;
            } else {
                confirmInput.classList.remove('error');
                confirmError.classList.remove('show');
                return true;
            }
        }

        // Add event listeners for real-time validation
        nameInput.addEventListener('input', validateName);
        emailInput.addEventListener('input', validateEmail);
        passwordInput.addEventListener('input', function() {
            validatePassword();
            if (confirmInput.value) validateConfirm();
        });
        confirmInput.addEventListener('input', validateConfirm);

        // Show error function
        function showError(message) {
            errorTextSpan.innerText = message;
            errorMessageDiv.classList.add('show');
            successMessageDiv.classList.remove('show');

            setTimeout(function() {
                errorMessageDiv.classList.remove('show');
            }, 5000);
        }

        // Show success function
        function showSuccess(message) {
            successTextSpan.innerText = message;
            successMessageDiv.classList.add('show');
            errorMessageDiv.classList.remove('show');
        }

        // Form submission with validation
        if (registerForm) {
            registerForm.addEventListener('submit', function(e) {
                // Validate all fields
                var isNameValid = validateName();
                var isEmailValid = validateEmail();
                var isPasswordValid = validatePassword();
                var isConfirmValid = validateConfirm();
                var isTermsChecked = termsCheckbox.checked;

                if (!isNameValid) {
                    e.preventDefault();
                    showError('Please enter your full name');
                    nameInput.focus();
                    return;
                }

                if (!isEmailValid) {
                    e.preventDefault();
                    showError('Please enter a valid email address');
                    emailInput.focus();
                    return;
                }

                if (!isPasswordValid) {
                    e.preventDefault();
                    showError('Password must be at least 8 characters long');
                    passwordInput.focus();
                    return;
                }

                if (!isConfirmValid) {
                    e.preventDefault();
                    showError('Passwords do not match');
                    confirmInput.focus();
                    return;
                }

                if (!isTermsChecked) {
                    e.preventDefault();
                    showError('Please accept the Terms of Service and Privacy Policy');
                    return;
                }

                // Show loading state
                registerBtn.classList.add('loading');
                registerBtn.innerHTML = '<i class="fas fa-spinner fa-spin" style="margin-right: 8px;"></i> Creating account...';
            });
        }

        // Social registration placeholder
        function socialRegister(provider) {
            showError(provider.charAt(0).toUpperCase() + provider.slice(1) + ' registration coming soon!');
            // Uncomment when implementing OAuth
            // window.location.href = contextPath + '/oauth2/authorization/' + provider;
        }

        // Hide messages when user starts typing
        function hideMessagesOnType() {
            var inputs = [nameInput, emailInput, passwordInput, confirmInput];
            inputs.forEach(input => {
                if (input) {
                    input.addEventListener('input', function() {
                        errorMessageDiv.classList.remove('show');
                        successMessageDiv.classList.remove('show');
                    });
                }
            });
        }

        hideMessagesOnType();

        console.log("EventSphere Register Page Loaded - Backend endpoint: " + contextPath + "/register");
    </script>
</body>
</html>