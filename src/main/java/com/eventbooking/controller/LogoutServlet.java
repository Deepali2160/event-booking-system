package com.eventbooking.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 🔥 GET SESSION (IF EXISTS)
        HttpSession session = request.getSession(false);

        if (session != null) {
            session.invalidate(); // 🔥 DESTROY SESSION
        }

        // 🔥 REDIRECT TO LOGIN PAGE
        response.sendRedirect(request.getContextPath() + "/views/login.jsp");
    }
}