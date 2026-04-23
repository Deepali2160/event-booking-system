<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.eventbooking.model.Event" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%
    Event e = (Event) request.getAttribute("event");
    if (e == null) {
        response.sendRedirect(request.getContextPath() + "/events");
        return;
    }

    String startDate = "";
    String endDate = "";

    if (e.getStartDate() != null) {
        startDate = e.getStartDate().format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));
    }

    if (e.getEndDate() != null) {
        endDate = e.getEndDate().format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm"));
    }

    String role = (String) session.getAttribute("role");
    if (role == null) role = "user";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - Edit Event</title>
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
            position: relative;
        }

        /* Animated background */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.3;
            pointer-events: none;
        }
        .orb-1 { width: 400px; height: 400px; background: #a855f7; top: -100px; left: -100px; animation: float 8s infinite; }
        .orb-2 { width: 500px; height: 500px; background: #ec4899; bottom: -150px; right: -100px; animation: float 10s infinite reverse; }

        @keyframes float {
            0%, 100% { transform: translate(0, 0); }
            50% { transform: translate(30px, 30px); }
        }

        /* Navbar */
        .navbar {
            background: rgba(10, 10, 42, 0.95);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 16px 40px;
            position: sticky;
            top: 0;
            z-index: 100;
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
        }

        .nav-links {
            display: flex;
            gap: 20px;
            align-items: center;
            flex-wrap: wrap;
        }

        .nav-link {
            color: #e2e8f0;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 8px;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
        }

        .nav-link:hover {
            background: rgba(168, 85, 247, 0.2);
            color: #d8b4fe;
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
            font-weight: 500;
        }

        .logout-btn:hover {
            background: rgba(239, 68, 68, 0.4);
        }

        /* Main Container */
        .main-container {
            max-width: 700px;
            margin: 0 auto;
            padding: 40px 20px;
        }

        /* Form Card */
        .form-card {
            background: rgba(15, 15, 45, 0.75);
            backdrop-filter: blur(10px);
            border-radius: 28px;
            border: 1px solid rgba(255, 255, 255, 0.12);
            overflow: hidden;
            animation: fadeInUp 0.5s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .form-header {
            background: linear-gradient(135deg, rgba(168, 85, 247, 0.2), rgba(236, 72, 153, 0.15));
            padding: 28px 32px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .form-header h2 {
            color: #ffffff;
            font-size: 26px;
            font-weight: 700;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .form-header h2 i {
            color: #d8b4fe;
            font-size: 28px;
        }

        .form-header p {
            color: #cbd5e1;
            font-size: 14px;
        }

        .event-id-badge {
            display: inline-block;
            background: rgba(168, 85, 247, 0.25);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            color: #d8b4fe;
            margin-top: 12px;
        }

        /* Form Body */
        .form-body {
            padding: 32px;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            color: #e2e8f0;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-group label i {
            margin-right: 8px;
            color: #d8b4fe;
        }

        .form-group label .required {
            color: #f87171;
            margin-left: 4px;
        }

        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 16px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 14px;
            font-size: 15px;
            color: #ffffff;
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
            background: #1e1b4b;
            color: #ffffff;
        }

        /* Date Row */
        .date-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* Slot Input with Controls */
        .slot-wrapper {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .slot-wrapper input {
            flex: 1;
            text-align: center;
            font-size: 16px;
            font-weight: 600;
        }

        .slot-control {
            background: rgba(168, 85, 247, 0.2);
            border: 1px solid rgba(168, 85, 247, 0.3);
            width: 44px;
            height: 44px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s;
            color: #d8b4fe;
            font-size: 20px;
            font-weight: bold;
        }

        .slot-control:hover {
            background: rgba(168, 85, 247, 0.4);
            transform: scale(1.05);
        }

        /* Alert Messages */
        .alert {
            padding: 14px 18px;
            border-radius: 12px;
            margin-bottom: 24px;
            display: none;
            align-items: center;
            gap: 12px;
            font-size: 14px;
            font-weight: 500;
        }

        .alert.show {
            display: flex;
        }

        .alert-error {
            background: rgba(239, 68, 68, 0.15);
            border-left: 3px solid #f87171;
            color: #fecaca;
        }

        .alert-success {
            background: rgba(16, 185, 129, 0.15);
            border-left: 3px solid #4ade80;
            color: #a7f3d0;
        }

        /* Button Group */
        .button-group {
            display: flex;
            gap: 16px;
            margin-top: 32px;
        }

        .btn-update {
            flex: 1;
            padding: 14px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border: none;
            border-radius: 14px;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Inter', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4);
        }

        .btn-update.loading {
            opacity: 0.7;
            cursor: not-allowed;
        }

        .btn-update.loading i {
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .btn-cancel {
            padding: 14px 28px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 14px;
            color: #e2e8f0;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-cancel:hover {
            background: rgba(255, 255, 255, 0.15);
            color: white;
        }

        /* Duration Preview */
        .duration-preview {
            background: rgba(168, 85, 247, 0.1);
            padding: 12px 16px;
            border-radius: 12px;
            font-size: 13px;
            color: #cbd5e1;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 8px;
        }

        .duration-preview i {
            color: #d8b4fe;
        }

        @media (max-width: 640px) {
            .form-header, .form-body {
                padding: 20px;
            }
            .date-row {
                grid-template-columns: 1fr;
                gap: 16px;
            }
            .navbar {
                padding: 12px 20px;
            }
            .button-group {
                flex-direction: column;
            }
            .slot-wrapper {
                flex-wrap: wrap;
            }
        }
    </style>
</head>
<body>
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>

    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-calendar-star"></i>
                EventSphere
            </div>
            <div class="nav-links">
                <% if ("admin".equals(role)) { %>
                    <a href="${pageContext.request.contextPath}/views/adminDashboard.jsp" class="nav-link"><i class="fas fa-chart-line"></i> Dashboard</a>
                <% } %>
                <a href="${pageContext.request.contextPath}/events" class="nav-link"><i class="fas fa-calendar"></i> Events</a>
                <a href="${pageContext.request.contextPath}/myBookings" class="nav-link"><i class="fas fa-ticket-alt"></i> My Bookings</a>
                <button class="logout-btn" onclick="logout()"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="form-card">
            <div class="form-header">
                <h2>
                    <i class="fas fa-pen"></i>
                    Edit Event
                </h2>
                <p>Update the event details below</p>
                <div class="event-id-badge">
                    <i class="fas fa-hashtag"></i> Event ID: <%= e.getId() %>
                </div>
            </div>

            <div class="form-body">
                <!-- Alert Messages -->
                <div id="errorAlert" class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <span id="errorText"></span>
                </div>
                <div id="successAlert" class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    <span id="successText"></span>
                </div>

                <!-- Edit Event Form - YOUR ORIGINAL FORM ACTION PRESERVED -->
                <form action="${pageContext.request.contextPath}/updateEvent" method="post" id="editEventForm">
                    <input type="hidden" name="id" value="<%= e.getId() %>">

                    <div class="form-group">
                        <label><i class="fas fa-heading"></i> Event Title <span class="required">*</span></label>
                        <input type="text" name="title" id="title" value="<%= e.getTitle() %>" required>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-tag"></i> Category <span class="required">*</span></label>
                        <select name="category" id="category">
                            <option value="Music" <%= e.getCategory().equals("Music") ? "selected" : "" %>>🎵 Music</option>
                            <option value="Tech" <%= e.getCategory().equals("Tech") ? "selected" : "" %>>💻 Tech</option>
                            <option value="Sports" <%= e.getCategory().equals("Sports") ? "selected" : "" %>>⚽ Sports</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label><i class="fas fa-users"></i> Maximum Capacity <span class="required">*</span></label>
                        <div class="slot-wrapper">
                            <div class="slot-control" onclick="changeSlots(-10)">-10</div>
                            <div class="slot-control" onclick="changeSlots(-1)">-</div>
                            <input type="number" name="maxSlots" id="maxSlots" min="1" value="<%= e.getMaxSlots() %>" required>
                            <div class="slot-control" onclick="changeSlots(1)">+</div>
                            <div class="slot-control" onclick="changeSlots(10)">+10</div>
                        </div>
                    </div>

                    <div class="date-row">
                        <div class="form-group">
                            <label><i class="fas fa-calendar-plus"></i> Start Date <span class="required">*</span></label>
                            <input type="datetime-local" name="startDate" id="startDate" value="<%= startDate %>" required>
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-calendar-times"></i> End Date <span class="required">*</span></label>
                            <input type="datetime-local" name="endDate" id="endDate" value="<%= endDate %>" required>
                        </div>
                    </div>

                    <!-- Duration Preview -->
                    <div class="duration-preview" id="durationPreview">
                        <i class="fas fa-hourglass-half"></i>
                        <span id="durationText">Calculating duration...</span>
                    </div>

                    <div class="button-group">
                        <button type="submit" class="btn-update" id="submitBtn">
                            <i class="fas fa-save"></i> Update Event
                        </button>
                        <a href="${pageContext.request.contextPath}/events" class="btn-cancel">
                            <i class="fas fa-times"></i> Cancel
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        // Get context path
        var contextPath = "<%= request.getContextPath() %>";

        // Slot control function
        function changeSlots(delta) {
            var slotsInput = document.getElementById('maxSlots');
            var currentValue = parseInt(slotsInput.value) || 1;
            var newValue = currentValue + delta;
            if (newValue >= 1 && newValue <= 10000) {
                slotsInput.value = newValue;
                // Trigger animation feedback
                slotsInput.style.transform = 'scale(1.05)';
                setTimeout(function() {
                    slotsInput.style.transform = 'scale(1)';
                }, 150);
            }
        }

        // Duration calculation
        function updateDuration() {
            var startDateStr = document.getElementById('startDate').value;
            var endDateStr = document.getElementById('endDate').value;
            var durationTextSpan = document.getElementById('durationText');

            if (startDateStr && endDateStr) {
                var start = new Date(startDateStr);
                var end = new Date(endDateStr);

                if (end > start) {
                    var diffMs = end - start;
                    var diffHours = diffMs / (1000 * 60 * 60);
                    var diffDays = Math.floor(diffHours / 24);
                    var remainingHours = diffHours % 24;

                    var durationText = '';
                    if (diffDays > 0) {
                        durationText += diffDays + ' day' + (diffDays > 1 ? 's' : '');
                        if (remainingHours > 0) {
                            durationText += ' and ';
                        }
                    }
                    if (remainingHours > 0) {
                        durationText += Math.round(remainingHours) + ' hour' + (remainingHours > 1 ? 's' : '');
                    }
                    if (durationText === '') durationText = 'Less than 1 hour';

                    durationTextSpan.innerHTML = '<i class="fas fa-clock"></i> Event duration: ' + durationText;
                } else if (endDateStr && startDateStr && end <= start) {
                    durationTextSpan.innerHTML = '<span style="color:#f87171;"><i class="fas fa-exclamation-triangle"></i> End date must be after start date</span>';
                }
            }
        }

        // Message handling
        var errorAlert = document.getElementById('errorAlert');
        var errorText = document.getElementById('errorText');
        var successAlert = document.getElementById('successAlert');
        var successText = document.getElementById('successText');

        function showError(message) {
            errorText.innerText = message;
            errorAlert.classList.add('show');
            setTimeout(function() {
                errorAlert.classList.remove('show');
            }, 5000);
        }

        function showSuccess(message) {
            successText.innerText = message;
            successAlert.classList.add('show');
            setTimeout(function() {
                successAlert.classList.remove('show');
            }, 3000);
        }

        // Check URL parameters for messages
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
            } else if (error === 'notfound') {
                showError('Event not found. It may have been deleted.');
            } else {
                showError('Failed to update event. Please try again.');
            }
        }

        if (success === 'true') {
            showSuccess('Event updated successfully!');
        }

        // Form validation before submit
        var editForm = document.getElementById('editEventForm');
        var submitBtn = document.getElementById('submitBtn');

        if (editForm) {
            editForm.addEventListener('submit', function(e) {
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
                var now = new Date();

                if (end <= start) {
                    e.preventDefault();
                    showError('End date must be after start date');
                    return;
                }

                // Show loading state
                submitBtn.classList.add('loading');
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-pulse"></i> Updating Event...';
            });
        }

        // Add event listeners for date changes
        var startDateInput = document.getElementById('startDate');
        var endDateInput = document.getElementById('endDate');

        if (startDateInput && endDateInput) {
            startDateInput.addEventListener('change', updateDuration);
            endDateInput.addEventListener('change', updateDuration);
        }

        // Calculate initial duration
        updateDuration();

        // Logout function
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                window.location.href = contextPath + '/logout';
            }
        }

        console.log("Edit Event Page Loaded - Event ID: <%= e.getId() %>");
    </script>
</body>
</html>