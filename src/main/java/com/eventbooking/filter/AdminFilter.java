package com.eventbooking.filter;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class AdminFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);

        String role = (session != null) ? (String) session.getAttribute("role") : null;

        String uri = request.getRequestURI().toLowerCase();
        String context = request.getContextPath().toLowerCase();

        // 🔥 admin protected routes (ONLY backend URLs, not JSP paths)
        boolean adminOnly =
                uri.contains("/addevent") ||
                        uri.contains("/editevent") ||
                        uri.contains("/deleteevent") ||
                        uri.contains("/updateevent") ||
                        uri.contains("/admindashboard");

        // ✅ if not admin page → allow
        if (!adminOnly) {
            chain.doFilter(req, res);
            return;
        }

        // 🔒 if admin page → check role
        if (session == null || role == null || !role.equalsIgnoreCase("admin")) {
            response.sendRedirect(request.getContextPath() + "/events?msg=Access Denied");
            return;
        }

        chain.doFilter(req, res);
    }
}