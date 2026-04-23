package com.eventbooking.controller;

import com.eventbooking.util.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.time.LocalDateTime;

public class UpdateEventServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // 🔥 BASIC FIELDS
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String category = request.getParameter("category");
            int maxSlots = Integer.parseInt(request.getParameter("maxSlots"));

            // 🔥 DATE VALUES FROM FORM
            String startDateStr = request.getParameter("startDate");
            String endDateStr = request.getParameter("endDate");

            LocalDateTime startDate = null;
            LocalDateTime endDate = null;

            if (startDateStr != null && !startDateStr.isEmpty()) {
                startDate = LocalDateTime.parse(startDateStr);
            }

            if (endDateStr != null && !endDateStr.isEmpty()) {
                endDate = LocalDateTime.parse(endDateStr);
            }

            Connection con = DBConnection.getConnection();

            // 🔥 FINAL QUERY (STATUS REMOVED - AUTO CALCULATED)
            String sql = "UPDATE events SET title=?, category=?, max_slots=?, start_date=?, end_date=? WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, title);
            ps.setString(2, category);
            ps.setInt(3, maxSlots);

            // 🔥 HANDLE START DATE
            if (startDate != null) {
                ps.setTimestamp(4, Timestamp.valueOf(startDate));
            } else {
                ps.setNull(4, java.sql.Types.TIMESTAMP);
            }

            // 🔥 HANDLE END DATE
            if (endDate != null) {
                ps.setTimestamp(5, Timestamp.valueOf(endDate));
            } else {
                ps.setNull(5, java.sql.Types.TIMESTAMP);
            }

            ps.setInt(6, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("events?msg=Event Updated Successfully");
            } else {
                response.sendRedirect("events?msg=Update Failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("events?msg=Error Occurred");
        }
    }
}