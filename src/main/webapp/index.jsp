<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - Event Booking & Management System</title>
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
            color: #ffffff;
            line-height: 1.5;
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 30px;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 25px 0;
            flex-wrap: wrap;
            gap: 20px;
        }

        .logo {
            font-size: 28px;
            font-weight: 800;
            background: linear-gradient(135deg, #ffffff, #a855f7, #ec4899);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo i {
            background: none;
            color: #a855f7;
        }

        .nav-buttons {
            display: flex;
            gap: 15px;
        }

        .btn-login {
            background: transparent;
            border: 1px solid rgba(255,255,255,0.3);
            color: white;
            padding: 10px 28px;
            border-radius: 40px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-login:hover {
            background: rgba(255,255,255,0.1);
            border-color: white;
            transform: translateY(-2px);
        }

        .btn-signup {
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border: none;
            padding: 10px 28px;
            border-radius: 40px;
            font-weight: 600;
            color: white;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(168, 85, 247, 0.3);
        }

        .btn-signup:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(168, 85, 247, 0.4);
        }

        /* Hero Section */
        .hero {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 50px;
            margin: 60px 0 100px;
            flex-wrap: wrap;
        }

        .hero-content {
            flex: 1;
        }

        .hero-badge {
            background: rgba(168, 85, 247, 0.2);
            display: inline-block;
            padding: 6px 18px;
            border-radius: 40px;
            font-size: 14px;
            margin-bottom: 25px;
            border: 1px solid rgba(168, 85, 247, 0.3);
        }

        .hero-content h1 {
            font-size: 52px;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 20px;
            background: linear-gradient(135deg, #ffffff, #c084fc, #60a5fa);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        .hero-sub {
            font-size: 18px;
            color: #cbd5e1;
            margin-bottom: 35px;
            max-width: 90%;
        }

        .cta-group {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .btn-primary {
            background: linear-gradient(135deg, #a855f7, #ec4899);
            padding: 14px 36px;
            border-radius: 50px;
            font-weight: 700;
            border: none;
            color: white;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(168, 85, 247, 0.4);
        }

        .btn-secondary {
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(10px);
            padding: 14px 36px;
            border-radius: 50px;
            font-weight: 600;
            border: 1px solid rgba(255,255,255,0.3);
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-secondary:hover {
            background: rgba(255,255,255,0.15);
            transform: translateY(-2px);
        }

        /* Floating Card */
        .hero-visual {
            flex: 1;
            display: flex;
            justify-content: center;
        }

        .floating-card {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(15px);
            border-radius: 35px;
            padding: 25px;
            width: 100%;
            max-width: 350px;
            border: 1px solid rgba(255,255,255,0.15);
            animation: float 5s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-15px); }
        }

        .card-image {
            background: linear-gradient(135deg, #3b2e6b, #1e1a4a);
            border-radius: 25px;
            height: 140px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 50px;
            margin-bottom: 20px;
        }

        .event-title {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .event-meta {
            display: flex;
            gap: 15px;
            margin: 15px 0;
            font-size: 13px;
            color: #cbd5e1;
        }

        .event-price {
            font-size: 24px;
            font-weight: 700;
            color: #c084fc;
        }

        /* Features Section */
        .features {
            margin: 80px 0;
        }

        .section-title {
            text-align: center;
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .section-subtitle {
            text-align: center;
            color: #cbd5e1;
            margin-bottom: 50px;
        }

        .features-grid {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .feature-card {
            flex: 1;
            min-width: 250px;
            background: rgba(255,255,255,0.04);
            backdrop-filter: blur(10px);
            border-radius: 25px;
            padding: 35px 25px;
            text-align: center;
            transition: all 0.3s;
            border: 1px solid rgba(255,255,255,0.08);
        }

        .feature-card:hover {
            transform: translateY(-10px);
            background: rgba(255,255,255,0.08);
            border-color: rgba(168, 85, 247, 0.3);
        }

        .feature-icon {
            font-size: 45px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 20px;
        }

        .feature-card h3 {
            font-size: 20px;
            margin-bottom: 12px;
        }

        .feature-card p {
            color: #cbd5e1;
            font-size: 14px;
        }

        /* Footer */
        .footer {
            border-top: 1px solid rgba(255,255,255,0.1);
            padding: 50px 0 30px;
            margin-top: 60px;
        }

        .footer-content {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-logo {
            max-width: 250px;
        }

        .footer-links {
            display: flex;
            gap: 50px;
            flex-wrap: wrap;
        }

        .footer-links div h4 {
            margin-bottom: 15px;
        }

        .footer-links div p {
            margin: 8px 0;
            color: #cbd5e1;
            cursor: pointer;
            transition: color 0.2s;
        }

        .footer-links div p:hover {
            color: #c084fc;
        }

        .copyright {
            text-align: center;
            color: #cbd5e1;
            font-size: 13px;
            padding-top: 20px;
        }

        @media (max-width: 768px) {
            .hero-content h1 { font-size: 36px; }
            .hero { text-align: center; }
            .hero-sub { max-width: 100%; }
            .cta-group { justify-content: center; }
            .container { padding: 0 20px; }
            .section-title { font-size: 28px; }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Navbar -->
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-calendar-star"></i>
                EventSphere
            </div>
            <div class="nav-buttons">
                <button class="btn-login" id="loginBtn">Log in</button>
                <button class="btn-signup" id="signupBtn">Sign up</button>
            </div>
        </nav>

        <!-- Hero Section -->
        <div class="hero">
            <div class="hero-content">
                <div class="hero-badge">
                    <i class="fas fa-bolt"></i> Powering 10,000+ events
                </div>
                <h1>Book experiences,<br>manage effortlessly.</h1>
                <p class="hero-sub">EventSphere brings unified ticketing, real-time insights, and attendee management into one elegant platform.</p>
                <div class="cta-group">
                    <button class="btn-primary" id="getStartedBtn">Get started <i class="fas fa-arrow-right"></i></button>
                    <button class="btn-secondary" id="demoBtn">Watch demo <i class="fas fa-play"></i></button>
                </div>
            </div>
            <div class="hero-visual">
                <div class="floating-card">
                    <div class="card-image">
                        <i class="fas fa-music"></i>
                    </div>
                    <div class="event-title">Summer Music Fest</div>
                    <div class="event-meta">
                        <span><i class="fas fa-map-marker-alt"></i> Central Park</span>
                        <span><i class="fas fa-calendar"></i> Aug 15, 2026</span>
                    </div>
                    <div class="event-price">from $39</div>
                </div>
            </div>
        </div>

        <!-- Features Section -->
        <div class="features">
            <h2 class="section-title">Everything you need to scale</h2>
            <p class="section-subtitle">Powerful tools for modern event organizers</p>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon"><i class="fas fa-ticket-alt"></i></div>
                    <h3>Smart Ticketing</h3>
                    <p>Dynamic pricing, QR check-in, and real-time availability tracking.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon"><i class="fas fa-chart-line"></i></div>
                    <h3>Analytics Hub</h3>
                    <p>Track attendance, revenue, and engagement with beautiful dashboards.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon"><i class="fas fa-users"></i></div>
                    <h3>Attendee CRM</h3>
                    <p>Manage guest lists, send reminders, and collect feedback easily.</p>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer class="footer">
            <div class="footer-content">
                <div class="footer-logo">
                    <div class="logo" style="margin-bottom: 10px;">
                        <i class="fas fa-calendar-star"></i> EventSphere
                    </div>
                    <p style="color: #cbd5e1; font-size: 14px;">The complete event infrastructure for modern creators.</p>
                </div>
                <div class="footer-links">
                    <div>
                        <h4>Product</h4>
                        <p>Features</p>
                        <p>Pricing</p>
                        <p>API</p>
                    </div>
                    <div>
                        <h4>Company</h4>
                        <p>About</p>
                        <p>Blog</p>
                        <p>Careers</p>
                    </div>
                    <div>
                        <h4>Resources</h4>
                        <p>Help Center</p>
                        <p>Community</p>
                        <p>Contact</p>
                    </div>
                </div>
            </div>
            <div class="copyright">
                © 2026 EventSphere. All rights reserved. Built for the future of events.
            </div>
        </footer>
    </div>

    <script>
        // Get context path from JSP
        var contextPath = "<%= request.getContextPath() %>";

        // Fix empty context path
        if (contextPath === "null" || contextPath === "") {
            contextPath = "";
        }

        console.log("Context Path: " + contextPath);

        // Navigation functions
        function goToLogin() {
            var url = contextPath + "/views/login.jsp";
            window.location.href = url;
        }

        function goToRegister() {
            var url = contextPath + "/views/register.jsp";
            window.location.href = url;
        }

        // Get buttons
        var loginBtn = document.getElementById('loginBtn');
        var signupBtn = document.getElementById('signupBtn');
        var getStartedBtn = document.getElementById('getStartedBtn');
        var demoBtn = document.getElementById('demoBtn');

        // Attach events
        if (loginBtn) {
            loginBtn.onclick = function(e) {
                e.preventDefault();
                goToLogin();
            };
        }

        if (signupBtn) {
            signupBtn.onclick = function(e) {
                e.preventDefault();
                goToRegister();
            };
        }

        if (getStartedBtn) {
            getStartedBtn.onclick = function(e) {
                e.preventDefault();
                goToRegister();
            };
        }

        if (demoBtn) {
            demoBtn.onclick = function(e) {
                e.preventDefault();
                // Show temporary message
                alert("✨ Demo preview coming soon! Sign up to get early access.");
            };
        }
    </script>
</body>
</html>