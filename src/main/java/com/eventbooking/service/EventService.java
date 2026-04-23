package com.eventbooking.service;

import com.eventbooking.model.Event;
import java.util.List;

public interface EventService {

    List<Event> getAllEvents();

    Event getEventById(int id);

    // 🔥 NEW: Filter events
    List<Event> filterEvents(String category, String status, String date);
}