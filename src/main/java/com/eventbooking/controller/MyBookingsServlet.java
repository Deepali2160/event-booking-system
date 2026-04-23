package com.eventbooking.controller;

import com.eventbooking.service.BookingService;
import com.eventbooking.serviceimpl.BookingServiceImpl;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class MyBookingsServlet extends HttpServlet {

    private BookingService bookingService = new BookingServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");

        List bookings = bookingService.getUserBookings(userId);

        request.setAttribute("bookings", bookings);

        RequestDispatcher rd = request.getRequestDispatcher("views/myBookings.jsp");
        rd.forward(request, response);
    }
}