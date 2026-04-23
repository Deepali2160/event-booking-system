<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - Add New Event</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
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
            padding: 20px;
        }

        /* Navbar */
        .navbar {
            background: rgba(10, 10, 42, 0.95);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 16px 40px;
            margin: -20px -20px 30px -20px;
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            font-size: 24px;
            font-weight: 700;
            background: linear-gradient(135deg, #ffffff, #c084fc);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .logo i {
            color: #a855f7;
            background: none;
            -webkit-background-clip: unset;
        }

        .admin-badge {
            background: rgba(168, 85, 247, 0.2);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
            color: #c084fc;
        }

        .nav-links {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }

        .nav-link {
            color: #cbd5e1;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 8px;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-link:hover {
            background: rgba(168, 85, 247, 0.1);
            color: #c084fc;
        }

        .logout-btn {
            background: rgba(239, 68, 68, 0.2);
            border: 1px solid rgba(239, 68, 68, 0.3);
            padding: 8px 20px;
            border-radius: 8px;
            color: #fecaca;
            cursor: pointer;
            transition: all 0.2s;
            font-family: 'Inter', sans-serif;
        }

        .logout-btn:hover {
            background: rgba(239, 68, 68, 0.4);
        }

        /* Main Container */
        .main-container {
            max-width: 600px;
            margin: 0 auto;
        }

        /* Form Card */
        .form-card {
            background: rgba(20, 20, 60, 0.6);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 40px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .form-header i {
            font-size: 48px;
            color: #a855f7;
            margin-bottom: 15px;
        }

        .form-header h2 {
            color: white;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .form-header p {
            color: #94a3b8;
            font-size: 14px;
        }

        /* Form Groups */
        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            color: #cbd5e1;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .form-group label i {
            margin-right: 8px;
            color: #a855f7;
        }

        .form-group label .required {
            color: #ef4444;
            margin-left: 4px;
        }

        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 16px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            font-size: 15px;
            color: white;
            font-family: 'Inter', sans-serif;
            transition: all 0.3s;
        }

        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #a855f7;
            background: rgba(168, 85, 247, 0.1);
            box-shadow: 0 0 0 3px rgba(168, 85, 247, 0.1);
        }

        .form-group input::placeholder {
            color: rgba(255, 255, 255, 0.3);
        }

        .form-group select option {
            background: #1a1a4a;
            color: white;
        }

        /* Date Row */
        .date-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        /* Submit Button */
        .submit-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border: none;
            border-radius: 12px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        .submit-btn.loading {
            opacity: 0.7;
            cursor: not-allowed;
        }

        /* Messages */
        .alert {
            padding: 14px 18px;
            border-radius: 12px;
            margin-bottom: 24px;
            display: none;
            align-items: center;
            gap: 12px;
            font-size: 14px;
        }

        .alert.show {
            display: flex;
        }

        .alert-error {
            background: rgba(239, 68, 68, 0.15);
            border-left: 3px solid #ef4444;
            color: #fecaca;
        }

        .alert-success {
            background: rgba(16, 185, 129, 0.15);
            border-left: 3px solid #10b981;
            color: #a7f3d0;
        }

        .back-link {
            text-align: center;
            margin-top: 24px;
        }

        .back-link a {
            color: #94a3b8;
            text-decoration: none;
            font-size: 14px;
            transition: color 0.2s;
        }

        .back-link a:hover {
            color: #a855f7;
        }

        @media (max-width: 640px) {
            .form-card {
                padding: 24px;
            }
            .date-row {
                grid-template-columns: 1fr;
            }
            .navbar {
                padding: 12px 20px;
            }
            .nav-container {
                flex-direction: column;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-calendar-star"></i>
                EventSphere
                <span class="admin-badge"><i class="fas fa-shield-alt"></i> Admin</span>
            </div>
            <div class="nav-links">
                <a href="<%= request.getContextPath() %>/admin/dashboard" class="nav-link"><i class="fas fa-chart-line"></i> Dashboard</a>
                <a href="<%= request.getContextPath() %>/views/addEvent.jsp" class="nav-link" style="color:#c084fc;"><i class="fas fa-plus-circle"></i> Add Event</a>
                <a href="<%= request.getContextPath() %>/events" class="nav-link"><i class="fas fa-calendar"></i> View Events</a>
                <button class="logout-btn" onclick="logout()"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="form-card">
            <div class="form-header">
                <i class="fas fa-plus-circle"></i>
                <h2>Add New Event</h2>
                <p>Fill in the details to create a new event</p>
            </div>

            <!-- Alert Messages -->
            <div id="errorAlert" class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                <span id="errorText"></span>
            </div>
            <div id="successAlert" class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                <span id="successText"></span>
            </div>

            <!-- YOUR ORIGINAL FORM - FULLY PRESERVED -->
            <form action="${pageContext.request.contextPath}/addEvent" method="post" id="eventForm">
                <div class="form-group">
                    <label><i class="fas fa-heading"></i> Title <span class="required">*</span></label>
                    <input type="text" name="title" id="title" placeholder="Enter event title" required>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-tag"></i> Category <span class="required">*</span></label>
                    <select name="category" id="category">
                        <option value="Music">🎵 Music</option>
                        <option value="Tech">💻 Tech</option>
                        <option value="Sports">⚽ Sports</option>
                    </select>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-users"></i> Max Slots <span class="required">*</span></label>
                    <input type="number" name="maxSlots" id="maxSlots" min="1" value="100" required>
                </div>

                <div class="date-row">
                    <div class="form-group">
                        <label><i class="fas fa-calendar-plus"></i> Start Date <span class="required">*</span></label>
                        <input type="datetime-local" name="startDate" id="startDate" required>
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-calendar-times"></i> End Date <span class="required">*</span></label>
                        <input type="datetime-local" name="endDate" id="endDate" required>
                    </div>
                </div>

                <button type="submit" class="submit-btn" id="submitBtn">
                    <i class="fas fa-calendar-plus"></i> Add Event
                </button>
            </form>

            <div class="back-link">
                <a href="<%= request.getContextPath() %>/admin/dashboard">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        </div>
    </div>

    <script>
        // Get context path
        var contextPath = "<%= request.getContextPath() %>";

        // Set default dates (tomorrow and day after tomorrow)
        function setDefaultDates() {
            var now = new Date();
            var tomorrow = new Date(now);
            tomorrow.setDate(tomorrow.getDate() + 1);
            tomorrow.setHours(10, 0, 0);

            var dayAfter = new Date(tomorrow);
            dayAfter.setDate(dayAfter.getDate() + 1);
            dayAfter.setHours(18, 0, 0);

            // Format for datetime-local input (YYYY-MM-DDThh:mm)
            function formatDateTime(date) {
                var year = date.getFullYear();
                var month = String(date.getMonth() + 1).padStart(2, '0');
                var day = String(date.getDate()).padStart(2, '0');
                var hours = String(date.getHours()).padStart(2, '0');
                var minutes = String(date.getMinutes()).padStart(2, '0');
                return year + '-' + month + '-' + day + 'T' + hours + ':' + minutes;
            }

            var startDateInput = document.getElementById('startDate');
            var endDateInput = document.getElementById('endDate');

            if (startDateInput && !startDateInput.value) {
                startDateInput.value = formatDateTime(tomorrow);
            }
            if (endDateInput && !endDateInput.value) {
                endDateInput.value = formatDateTime(dayAfter);
            }
        }

        // Show error message
        function showError(message) {
            var errorAlert = document.getElementById('errorAlert');
            var errorText = document.getElementById('errorText');
            errorText.innerText = message;
            errorAlert.classList.add('show');

            // Hide success alert if showing
            document.getElementById('successAlert').classList.remove('show');

            // Auto hide after 5 seconds
            setTimeout(function() {
                errorAlert.classList.remove('show');
            }, 5000);
        }

        // Show success message
        function showSuccess(message) {
            var successAlert = document.getElementById('successAlert');
            var successText = document.getElementById('successText');
            successText.innerText = message;
            successAlert.classList.add('show');

            // Hide error alert if showing
            document.getElementById('errorAlert').classList.remove('show');
        }

        // Check URL parameters for messages from backend
        var urlParams = new URLSearchParams(window.location.search);
        var error = urlParams.get('error');
        var success = urlParams.get('success');

        if (error) {
            if (error === 'invalid') {
                showError('Invalid event details. Please check all fields.');
            } else if (error === 'date') {
                showError('Invalid date range. End date must be after start date.');
            } else if (error === 'capacity') {
                showError('Maximum capacity must be at least 1.');
            } else if (error === 'duplicate') {
                showError('An event with this title already exists. Please use a different title.');
            } else {
                showError('Failed to add event. Please try again.');
            }
        }

        if (success === 'true') {
            showSuccess('Event created successfully! Redirecting to events list...');
            setTimeout(function() {
                window.location.href = contextPath + '/events';
            }, 2000);
        }

        // Form validation before submit
        var form = document.getElementById('eventForm');
        var submitBtn = document.getElementById('submitBtn');

        if (form) {
            form.addEventListener('submit', function(e) {
                var title = document.getElementById('title').value.trim();
                var maxSlots = parseInt(document.getElementById('maxSlots').value);
                var startDate = document.getElementById('startDate').value;
                var endDate = document.getElementById('endDate').value;

                // Validate title
                if (!title) {
                    e.preventDefault();
                    showError('Please enter an event title');
                    document.getElementById('title').focus();
                    return;
                }

                if (title.length < 3) {
                    e.preventDefault();
                    showError('Event title must be at least 3 characters');
                    document.getElementById('title').focus();
                    return;
                }

                // Validate max slots
                if (isNaN(maxSlots) || maxSlots < 1) {
                    e.preventDefault();
                    showError('Maximum capacity must be at least 1');
                    document.getElementById('maxSlots').focus();
                    return;
                }

                // Validate dates
                if (!startDate) {
                    e.preventDefault();
                    showError('Please select a start date and time');
                    return;
                }

                if (!endDate) {
                    e.preventDefault();
                    showError('Please select an end date and time');
                    return;
                }

                var start = new Date(startDate);
                var end = new Date(endDate);

                if (end <= start) {
                    e.preventDefault();
                    showError('End date must be after start date');
                    return;
                }

                // Show loading state
                submitBtn.classList.add('loading');
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-pulse"></i> Adding Event...';
            });
        }

        // Logout function
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                window.location.href = contextPath + '/logout';
            }
        }

        // Set default dates on page load
        setDefaultDates();

        console.log("Add Event Page Loaded - Form action: " + contextPath + "/addEvent");
    </script>
</body>
</html>