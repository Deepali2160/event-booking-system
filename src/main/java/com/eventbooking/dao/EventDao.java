package com.eventbooking.dao;

import com.eventbooking.model.Event;
import java.util.List;

public interface EventDao {

    List<Event> getAllEvents();

    Event getEventById(int id);

    // 🔥 NEW: Advanced filtering (IMPORTANT)
    List<Event> searchEvents(String category, String status, String date);
}