package com.eventbooking.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

import com.eventbooking.util.DBConnection;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM users WHERE username=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // 🔥 SESSION CREATE
                HttpSession session = request.getSession();
                session.setAttribute("userId", rs.getInt("id"));
                session.setAttribute("username", rs.getString("username"));

                // 🔥 ROLE FROM DATABASE (IMPORTANT FIX)
                String role = rs.getString("role");
                session.setAttribute("role", role);

                // 🔥 REDIRECT BASED ON ROLE
                if ("admin".equalsIgnoreCase(role)) {
                    response.sendRedirect("views/adminDashboard.jsp");
                } else {
                    response.sendRedirect("events");
                }

            } else {
                response.sendRedirect("views/login.jsp?msg=Invalid Credentials");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("views/login.jsp?msg=Server Error");
        }
    }
}
