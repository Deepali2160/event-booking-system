package com.eventbooking.controller;

import com.eventbooking.model.Event;
import com.eventbooking.service.EventService;
import com.eventbooking.serviceimpl.EventServiceImpl;
import com.eventbooking.service.BookingService;
import com.eventbooking.serviceimpl.BookingServiceImpl;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class EventServlet extends HttpServlet {

    private EventService eventService = new EventServiceImpl();
    private BookingService bookingService = new BookingServiceImpl(); // 🔥 NEW

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String category = request.getParameter("category");
        String status = request.getParameter("status");
        String date = request.getParameter("date");

        List<Event> events;

        if ((category != null && !category.isEmpty()) ||
                (status != null && !status.isEmpty()) ||
                (date != null && !date.isEmpty())) {

            events = eventService.filterEvents(category, status, date);

        } else {
            events = eventService.getAllEvents();
        }

        // 🔥 NEW: BOOKING COUNT MAP
        Map<Integer, Integer> bookingMap = new HashMap<>();

        for (Event e : events) {
            int count = bookingService.getBookingCount(e.getId());
            bookingMap.put(e.getId(), count);
        }

        // 🔥 SEND BOTH
        request.setAttribute("events", events);
        request.setAttribute("bookingMap", bookingMap);

        RequestDispatcher rd = request.getRequestDispatcher("views/events.jsp");
        rd.forward(request, response);
    }
}