package com.eventbooking.controller;

import com.eventbooking.util.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class DeleteEventServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM events WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("events?msg=Event Deleted Successfully");
            } else {
                response.sendRedirect("events?msg=Delete Failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("events?msg=Error Occurred");
        }
    }
}