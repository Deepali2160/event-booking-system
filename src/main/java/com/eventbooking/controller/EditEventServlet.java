package com.eventbooking.controller;

import com.eventbooking.dao.EventDao;
import com.eventbooking.daoimpl.EventDaoImpl;
import com.eventbooking.model.Event;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class EditEventServlet extends HttpServlet {

    private EventDao eventDao = new EventDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            Event event = eventDao.getEventById(id);

            request.setAttribute("event", event);

            RequestDispatcher rd = request.getRequestDispatcher("views/editEvent.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("events?msg=Error loading event");
        }
    }
}