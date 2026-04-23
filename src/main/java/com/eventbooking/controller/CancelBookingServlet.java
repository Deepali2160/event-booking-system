package com.eventbooking.controller;

import com.eventbooking.service.BookingService;
import com.eventbooking.serviceimpl.BookingServiceImpl;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class CancelBookingServlet extends HttpServlet {

    private BookingService bookingService = new BookingServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int bookingId = Integer.parseInt(request.getParameter("id"));

            boolean isDeleted = bookingService.cancelBooking(bookingId);

            if (isDeleted) {
                response.sendRedirect("myBookings?msg=Booking Cancelled!");
            } else {
                response.sendRedirect("myBookings?msg=Error cancelling booking");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("myBookings?msg=Something went wrong");
        }
    }
}