package com.eventbooking.serviceimpl;

import com.eventbooking.dao.EventDao;
import com.eventbooking.daoimpl.EventDaoImpl;
import com.eventbooking.model.Event;
import com.eventbooking.service.EventService;

import java.util.List;
import java.util.stream.Collectors;

public class EventServiceImpl implements EventService {

    private EventDao eventDao = new EventDaoImpl();

    // ✅ SIMPLE GET ALL (NO STATUS SET)
    @Override
    public List<Event> getAllEvents() {
        return eventDao.getAllEvents();   // status already handled in model
    }

    @Override
    public Event getEventById(int id) {
        return eventDao.getEventById(id);
    }

    // 🔥 FILTER LOGIC (FINAL CORRECT)
    @Override
    public List<Event> filterEvents(String category, String status, String date) {

        List<Event> events = getAllEvents();

        return events.stream()
                .filter(e ->
                        (category == null || category.isEmpty()
                                || e.getCategory().equalsIgnoreCase(category))
                )
                .filter(e ->
                        (status == null || status.isEmpty()
                                || e.getStatus().equalsIgnoreCase(status))
                )
                .filter(e ->
                        (date == null || date.isEmpty()
                                || (e.getStartDate() != null &&
                                e.getStartDate().toLocalDate().toString().equals(date)))
                )
                .collect(Collectors.toList());
    }
}