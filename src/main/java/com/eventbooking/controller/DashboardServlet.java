package com.eventbooking.controller;

import com.eventbooking.model.Event;
import com.eventbooking.service.EventService;
import com.eventbooking.service.BookingService;
import com.eventbooking.serviceimpl.EventServiceImpl;
import com.eventbooking.serviceimpl.BookingServiceImpl;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class DashboardServlet extends HttpServlet {

    private EventService eventService = new EventServiceImpl();
    private BookingService bookingService = new BookingServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            // 🔥 GET ALL EVENTS
            List<Event> eventList = eventService.getAllEvents();

            // 🔥 TOTAL EVENTS
            int totalEvents = eventList.size();

            // 🔥 TOTAL BOOKINGS (GLOBAL COUNT)
            int totalBookings = 0;

            // 🔥 BOOKING MAP (for charts)
            Map<Integer, Integer> bookingMap = new HashMap<>();

            for (Event e : eventList) {

                int count = bookingService.getBookingCount(e.getId());

                bookingMap.put(e.getId(), count);

                totalBookings += count;
            }

            // 🔥 SET ATTRIBUTES FOR JSP
            request.setAttribute("eventList", eventList);
            request.setAttribute("totalEvents", totalEvents);
            request.setAttribute("totalBookings", totalBookings);
            request.setAttribute("bookingMap", bookingMap);

            // 🔥 FORWARD TO DASHBOARD
            RequestDispatcher rd = request.getRequestDispatcher("views/admindashboard.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}