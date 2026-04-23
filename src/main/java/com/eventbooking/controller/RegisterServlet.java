package com.eventbooking.controller;

import com.eventbooking.util.DBConnection;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String username = request.getParameter("name");
            String password = request.getParameter("password");

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO users(username, password) VALUES (?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("views/login.jsp?msg=Registration Successful");
            } else {
                response.sendRedirect("views/register.jsp?msg=Registration Failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("views/register.jsp?msg=Error occurred");
        }
    }
}