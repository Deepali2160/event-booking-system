<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="com.eventbooking.model.Event" %>

<%
    String role = (String) session.getAttribute("role");
    if (role == null) role = "user";

    Map<Integer, Integer> bookingMap =
            (Map<Integer, Integer>) request.getAttribute("bookingMap");

    // Get filter values for preserving selections
    String selectedCategory = request.getParameter("category");
    String selectedStatus = request.getParameter("status");
    String selectedDate = request.getParameter("date");
    if (selectedCategory == null) selectedCategory = "";
    if (selectedStatus == null) selectedStatus = "";
    if (selectedDate == null) selectedDate = "";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EventSphere - Events</title>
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

        .nav-link:hover, .nav-link.active {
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
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px 40px;
        }

        /* Header */
        .page-header {
            margin-bottom: 30px;
        }

        .page-header h1 {
            font-size: 32px;
            font-weight: 700;
            background: linear-gradient(135deg, #ffffff, #d8b4fe);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
            margin-bottom: 8px;
        }

        .page-header p {
            color: #cbd5e1;
            font-size: 16px;
        }

        /* Filter Bar */
        .filter-bar {
            background: rgba(20, 20, 60, 0.6);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 20px 24px;
            margin-bottom: 30px;
            border: 1px solid rgba(255, 255, 255, 0.15);
        }

        .filter-form {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: flex-end;
        }

        .filter-group {
            flex: 1;
            min-width: 150px;
        }

        .filter-group label {
            display: block;
            color: #e2e8f0;
            font-size: 13px;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .filter-group select, .filter-group input {
            width: 100%;
            padding: 10px 12px;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            color: #ffffff;
            font-family: 'Inter', sans-serif;
            font-size: 14px;
            cursor: pointer;
        }

        .filter-group select option {
            background: #1e1b4b;
            color: #ffffff;
        }

        .filter-group select:focus, .filter-group input:focus {
            outline: none;
            border-color: #a855f7;
            background: rgba(168, 85, 247, 0.15);
        }

        .filter-btn {
            padding: 10px 24px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border: none;
            border-radius: 10px;
            color: white;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .reset-btn {
            padding: 10px 20px;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            color: #e2e8f0;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }

        .reset-btn:hover {
            background: rgba(255, 255, 255, 0.2);
            color: white;
        }

        /* View Toggle */
        .view-toggle {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 20px;
            gap: 10px;
        }

        .toggle-btn {
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            padding: 8px 18px;
            border-radius: 10px;
            color: #cbd5e1;
            cursor: pointer;
            transition: all 0.2s;
            font-weight: 500;
        }

        .toggle-btn.active {
            background: rgba(168, 85, 247, 0.25);
            border-color: #a855f7;
            color: #d8b4fe;
        }

        .toggle-btn:hover {
            background: rgba(168, 85, 247, 0.15);
        }

        /* Events Grid */
        .events-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(360px, 1fr));
            gap: 24px;
            margin-top: 20px;
        }

        .event-card {
            background: rgba(15, 15, 45, 0.7);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            border: 1px solid rgba(255, 255, 255, 0.12);
            overflow: hidden;
            transition: all 0.3s;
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

        .event-card:hover {
            transform: translateY(-5px);
            border-color: rgba(168, 85, 247, 0.4);
            box-shadow: 0 20px 30px rgba(0, 0, 0, 0.4);
            background: rgba(20, 20, 55, 0.8);
        }

        .event-header {
            background: linear-gradient(135deg, rgba(168, 85, 247, 0.25), rgba(236, 72, 153, 0.2));
            padding: 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .event-title {
            font-size: 20px;
            font-weight: 700;
            color: #ffffff;
            margin-bottom: 8px;
        }

        .event-category {
            display: inline-block;
            padding: 4px 12px;
            background: rgba(168, 85, 247, 0.3);
            border-radius: 20px;
            font-size: 12px;
            color: #d8b4fe;
            font-weight: 500;
        }

        .event-body {
            padding: 20px;
        }

        .event-info {
            margin-bottom: 15px;
        }

        .event-info-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 14px;
        }

        .event-info-label {
            color: #a0aec0;
            font-weight: 500;
        }

        .event-info-value {
            color: #f1f5f9;
            font-weight: 600;
        }

        .seats-bar {
            background: rgba(255, 255, 255, 0.15);
            border-radius: 10px;
            height: 8px;
            overflow: hidden;
            margin: 15px 0;
        }

        .seats-fill {
            background: linear-gradient(90deg, #a855f7, #ec4899);
            height: 100%;
            border-radius: 10px;
            transition: width 0.3s;
        }

        .status-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .status-Upcoming { background: rgba(34, 197, 94, 0.2); color: #4ade80; }
        .status-Ongoing { background: rgba(245, 158, 11, 0.2); color: #fbbf24; }
        .status-Completed { background: rgba(107, 114, 128, 0.3); color: #9ca3af; }

        .event-actions {
            display: flex;
            gap: 12px;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .btn-book {
            flex: 1;
            padding: 10px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border: none;
            border-radius: 12px;
            color: white;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            transition: all 0.2s;
        }

        .btn-book:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(168, 85, 247, 0.4);
        }

        .btn-disabled {
            flex: 1;
            padding: 10px;
            background: rgba(75, 85, 99, 0.5);
            border-radius: 12px;
            color: #9ca3af;
            text-align: center;
            font-weight: 600;
            cursor: not-allowed;
        }

        .btn-edit, .btn-delete {
            padding: 8px 14px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.15);
            border-radius: 10px;
            color: #e2e8f0;
            text-decoration: none;
            font-size: 13px;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-edit:hover { background: rgba(168, 85, 247, 0.25); color: #d8b4fe; }
        .btn-delete:hover { background: rgba(239, 68, 68, 0.25); color: #f87171; }

        /* Table View */
        .events-table {
            display: none;
            background: rgba(15, 15, 45, 0.7);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            overflow-x: auto;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .events-table.show {
            display: block;
        }

        .events-grid.hide {
            display: none;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
        }

        th {
            color: #d8b4fe;
            font-weight: 600;
            font-size: 14px;
        }

        td {
            color: #e2e8f0;
            font-size: 14px;
        }

        table a {
            color: #a855f7;
            text-decoration: none;
            font-weight: 500;
        }

        table a:hover {
            text-decoration: underline;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px;
            background: rgba(20, 20, 60, 0.5);
            border-radius: 20px;
        }

        .empty-state i {
            font-size: 64px;
            color: #a855f7;
            margin-bottom: 20px;
            opacity: 0.6;
        }

        .empty-state p {
            color: #cbd5e1;
            font-size: 16px;
        }

        /* Message */
        .msg-success {
            background: rgba(16, 185, 129, 0.15);
            border-left: 3px solid #10b981;
            padding: 12px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            color: #a7f3d0;
            font-weight: 500;
        }

        @media (max-width: 768px) {
            .main-container { padding: 20px; }
            .navbar { padding: 12px 20px; }
            .filter-form { flex-direction: column; }
            .filter-group { width: 100%; }
            .events-grid { grid-template-columns: 1fr; }
            .view-toggle { justify-content: center; }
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
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/events" class="nav-link active"><i class="fas fa-calendar"></i> Events</a>
                <% } %>
                <a href="${pageContext.request.contextPath}/myBookings" class="nav-link"><i class="fas fa-ticket-alt"></i> My Bookings</a>
                <button class="logout-btn" onclick="logout()"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="page-header">
            <h1>Discover Events</h1>
            <p>Find and book amazing experiences around you</p>
        </div>

        <!-- Success Message -->
        <%
            String msg = request.getParameter("msg");
            if (msg != null) {
        %>
            <div class="msg-success">
                <i class="fas fa-check-circle"></i> <%= msg %>
            </div>
        <%
            }
        %>

        <!-- Filter Bar -->
        <div class="filter-bar">
            <form method="get" action="${pageContext.request.contextPath}/events" class="filter-form">
                <div class="filter-group">
                    <label><i class="fas fa-tag"></i> Category</label>
                    <select name="category">
                        <option value="">All Categories</option>
                        <option value="Music" <%= "Music".equals(selectedCategory) ? "selected" : "" %>>🎵 Music</option>
                        <option value="Tech" <%= "Tech".equals(selectedCategory) ? "selected" : "" %>>💻 Tech</option>
                        <option value="Sports" <%= "Sports".equals(selectedCategory) ? "selected" : "" %>>⚽ Sports</option>
                    </select>
                </div>
                <div class="filter-group">
                    <label><i class="fas fa-clock"></i> Status</label>
                    <select name="status">
                        <option value="">All Status</option>
                        <option value="Upcoming" <%= "Upcoming".equals(selectedStatus) ? "selected" : "" %>>🟢 Upcoming</option>
                        <option value="Ongoing" <%= "Ongoing".equals(selectedStatus) ? "selected" : "" %>>🟠 Ongoing</option>
                        <option value="Completed" <%= "Completed".equals(selectedStatus) ? "selected" : "" %>>⚪ Completed</option>
                    </select>
                </div>
                <div class="filter-group">
                    <label><i class="fas fa-calendar"></i> Date</label>
                    <input type="date" name="date" value="<%= selectedDate %>">
                </div>
                <button type="submit" class="filter-btn"><i class="fas fa-search"></i> Apply</button>
                <a href="${pageContext.request.contextPath}/events" class="reset-btn"><i class="fas fa-redo"></i> Reset</a>
            </form>
        </div>

        <!-- View Toggle -->
        <div class="view-toggle">
            <button class="toggle-btn active" onclick="toggleView('grid')"><i class="fas fa-th-large"></i> Grid View</button>
            <button class="toggle-btn" onclick="toggleView('table')"><i class="fas fa-table"></i> Table View</button>
        </div>

        <%
            List<Event> events = (List<Event>) request.getAttribute("events");
            if (events != null && !events.isEmpty()) {
        %>

        <!-- Grid View -->
        <div id="gridView" class="events-grid">
            <% for (Event e : events) {
                int booked = bookingMap != null ? bookingMap.getOrDefault(e.getId(), 0) : 0;
                int seatsLeft = e.getMaxSlots() - booked;
                int bookedPercent = (int) ((double) booked / e.getMaxSlots() * 100);
                String statusClass = "status-" + e.getStatus();
            %>
            <div class="event-card">
                <div class="event-header">
                    <div class="event-title"><%= e.getTitle() %></div>
                    <span class="event-category"><i class="fas fa-tag"></i> <%= e.getCategory() %></span>
                </div>
                <div class="event-body">
                    <div class="event-info">
                        <div class="event-info-item">
                            <span class="event-info-label"><i class="fas fa-users"></i> Booked / Total</span>
                            <span class="event-info-value"><%= booked %> / <%= e.getMaxSlots() %></span>
                        </div>
                        <div class="seats-bar">
                            <div class="seats-fill" style="width: <%= bookedPercent %>%"></div>
                        </div>
                        <div class="event-info-item">
                            <span class="event-info-label"><i class="fas fa-chair"></i> Seats Available</span>
                            <span class="event-info-value"><%= seatsLeft %></span>
                        </div>
                    </div>
                    <div style="text-align: center; margin: 15px 0;">
                        <span class="status-badge <%= statusClass %>"><%= e.getStatus() %></span>
                    </div>
                    <div class="event-actions">
                        <%
                            if ("Completed".equalsIgnoreCase(e.getStatus())) {
                        %>
                            <span class="btn-disabled"><i class="fas fa-ban"></i> Event Closed</span>
                        <%
                            } else if (booked >= e.getMaxSlots()) {
                        %>
                            <span class="btn-disabled"><i class="fas fa-times-circle"></i> Sold Out</span>
                        <%
                            } else {
                        %>
                            <a href="${pageContext.request.contextPath}/book?eventId=<%= e.getId() %>" class="btn-book">
                                <i class="fas fa-ticket-alt"></i> Book Now
                            </a>
                        <%
                            }
                        %>
                        <% if ("admin".equals(role)) { %>
                            <a href="${pageContext.request.contextPath}/editEvent?id=<%= e.getId() %>" class="btn-edit">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                            <a href="${pageContext.request.contextPath}/deleteEvent?id=<%= e.getId() %>" class="btn-delete"
                               onclick="return confirm('Are you sure you want to delete this event?')">
                                <i class="fas fa-trash"></i> Delete
                            </a>
                        <% } %>
                    </div>
                </div>
            </div>
            <% } %>
        </div>

        <!-- Table View -->
        <div id="tableView" class="events-table">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Category</th>
                        <th>Booked / Total</th>
                        <th>Available</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Event e : events) {
                        int booked = bookingMap != null ? bookingMap.getOrDefault(e.getId(), 0) : 0;
                        int seatsLeft = e.getMaxSlots() - booked;
                    %>
                    <tr>
                        <td><%= e.getId() %></td>
                        <td><strong><%= e.getTitle() %></strong></td>
                        <td><%= e.getCategory() %></td>
                        <td><%= booked %> / <%= e.getMaxSlots() %></td>
                        <td><%= seatsLeft %></td>
                        <td style="color: <%= "Completed".equals(e.getStatus()) ? "#f87171" : "Ongoing".equals(e.getStatus()) ? "#fbbf24" : "#4ade80" %>; font-weight: 600;">
                            <%= e.getStatus() %>
                        </td>
                        <td>
                            <%
                                if ("Completed".equalsIgnoreCase(e.getStatus())) {
                            %>
                                <span style="color:#9ca3af;">Closed</span>
                            <%
                                } else if (booked >= e.getMaxSlots()) {
                            %>
                                <span style="color:#f87171;">Full</span>
                            <%
                                } else {
                            %>
                                <a href="${pageContext.request.contextPath}/book?eventId=<%= e.getId() %>" style="color:#4ade80;">Book</a>
                            <%
                                }
                            %>
                            <% if ("admin".equals(role)) { %>
                                | <a href="${pageContext.request.contextPath}/editEvent?id=<%= e.getId() %>">Edit</a>
                                | <a href="${pageContext.request.contextPath}/deleteEvent?id=<%= e.getId() %>"
                                     onclick="return confirm('Are you sure?')">Delete</a>
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <%
            } else {
        %>
        <div class="empty-state">
            <i class="fas fa-calendar-times"></i>
            <p>No events found matching your criteria.</p>
            <p style="margin-top: 10px; font-size: 14px;">Try adjusting your filters or check back later for new events.</p>
        </div>
        <%
            }
        %>
    </div>

    <script>
        // View toggle functionality
        function toggleView(view) {
            var gridView = document.getElementById('gridView');
            var tableView = document.getElementById('tableView');
            var btns = document.querySelectorAll('.toggle-btn');

            btns.forEach(btn => btn.classList.remove('active'));

            if (view === 'grid') {
                gridView.classList.remove('hide');
                tableView.classList.remove('show');
                btns[0].classList.add('active');
                localStorage.setItem('eventView', 'grid');
            } else {
                gridView.classList.add('hide');
                tableView.classList.add('show');
                btns[1].classList.add('active');
                localStorage.setItem('eventView', 'table');
            }
        }

        // Load saved view preference
        var savedView = localStorage.getItem('eventView');
        if (savedView === 'table') {
            toggleView('table');
        } else {
            toggleView('grid');
        }

        // Logout function
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                window.location.href = '${pageContext.request.contextPath}/logout';
            }
        }
    </script>
</body>
</html>