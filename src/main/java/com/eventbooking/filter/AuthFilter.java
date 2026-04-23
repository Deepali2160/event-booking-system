package com.eventbooking.filter;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        String uri = request.getRequestURI().toLowerCase();
        String context = request.getContextPath().toLowerCase();

        HttpSession session = request.getSession(false);

        boolean loggedIn = (session != null && session.getAttribute("userId") != null);

        // ✅ PUBLIC PAGES (NO LOGIN REQUIRED)
        boolean isLoginPage = uri.contains("/login.jsp") || uri.contains("/login");
        boolean isRegisterPage = uri.contains("/register.jsp") || uri.contains("/register");
        boolean isStatic = uri.contains("/css") || uri.contains("/js");

        // ✅ FIX: ROOT /index handling (MOST IMPORTANT)
        boolean isHome =
                uri.equals(context + "/") ||
                        uri.equals(context) ||
                        uri.endsWith("/index.jsp");

        // 🔓 allow public pages
        if (isLoginPage || isRegisterPage || isStatic || isHome) {
            chain.doFilter(req, res);
            return;
        }

        // 🔒 not logged in → redirect login
        if (!loggedIn) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }

        // ✅ logged in → allow request
        chain.doFilter(req, res);
    }
}