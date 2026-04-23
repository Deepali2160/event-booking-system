package com.eventbooking.controller;

import com.eventbooking.util.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.time.LocalDateTime;

public class AddEventServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String title = request.getParameter("title");
            String category = request.getParameter("category");
            int maxSlots = Integer.parseInt(request.getParameter("maxSlots"));

            // 🔥 GET DATE STRINGS
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");

            LocalDateTime startDate = null;
            LocalDateTime endDate = null;

            // 🔥 PARSE DATE
            if (startDateStr != null && !startDateStr.isEmpty()) {
                startDate = LocalDateTime.parse(startDateStr);
            }

            if (endDateStr != null && !endDateStr.isEmpty()) {
                endDate = LocalDateTime.parse(endDateStr);
            }

            // 🔥 VALIDATION (IMPORTANT)
            if (startDate != null && endDate != null && endDate.isBefore(startDate)) {
                response.sendRedirect("views/addEvent.jsp?msg=End date must be after start date");
                return;
            }

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO events(title, category, max_slots, start_date, end_date) VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, category);
            ps.setInt(3, maxSlots);

            // 🔥 SET TIMESTAMP (CORRECT WAY)
            if (startDate != null) {
                ps.setTimestamp(4, Timestamp.valueOf(startDate));
            } else {
                ps.setNull(4, java.sql.Types.TIMESTAMP);
            }

            if (endDate != null) {
                ps.setTimestamp(5, Timestamp.valueOf(endDate));
            } else {
                ps.setNull(5, java.sql.Types.TIMESTAMP);
            }

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("events?msg=Event Added Successfully");
            } else {
                response.sendRedirect("views/addEvent.jsp?msg=Failed to Add Event");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("views/addEvent.jsp?msg=Error Occurred");
        }
    }
}