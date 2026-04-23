package com.eventbooking.controller;

import com.eventbooking.dao.EventDao;
import com.eventbooking.daoimpl.EventDaoImpl;
import com.eventbooking.model.Event;
import com.eventbooking.service.BookingService;
import com.eventbooking.serviceimpl.BookingServiceImpl;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class BookingServlet extends HttpServlet {

    private BookingService bookingService = new BookingServiceImpl();
    private EventDao eventDao = new EventDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session = request.getSession(false);

            // 🔴 LOGIN CHECK
            if (session == null || session.getAttribute("userId") == null) {
                response.sendRedirect("views/login.jsp?msg=Please login first");
                return;
            }

            int userId = (int) session.getAttribute("userId");
            int eventId = Integer.parseInt(request.getParameter("eventId"));

            Event event = eventDao.getEventById(eventId);

            if (event == null) {
                response.sendRedirect("events?msg=Event not found");
                return;
            }

            // 🔴 COMPLETED BLOCK
            if ("Completed".equalsIgnoreCase(event.getStatus())) {
                response.sendRedirect("events?msg=Booking Closed (Event Completed)");
                return;
            }

            // 🔥 FULL CHECK (NEW)
            int bookedCount = bookingService.getBookingCount(eventId);

            if (bookedCount >= event.getMaxSlots()) {
                response.sendRedirect("events?msg=Event Full");
                return;
            }

            // ✅ BOOK EVENT
            boolean isBooked = bookingService.bookEvent(userId, eventId);

            if (isBooked) {
                response.sendRedirect("events?msg=Booking Successful!");
            } else {
                response.sendRedirect("events?msg=Booking Failed (Already Booked)");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("events?msg=Something went wrong!");
        }
    }
}