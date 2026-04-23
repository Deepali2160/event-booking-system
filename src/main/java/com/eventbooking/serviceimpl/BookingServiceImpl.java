package com.eventbooking.serviceimpl;

import com.eventbooking.dao.BookingDao;
import com.eventbooking.dao.EventDao;
import com.eventbooking.daoimpl.BookingDaoImpl;
import com.eventbooking.daoimpl.EventDaoImpl;
import com.eventbooking.model.Booking;
import com.eventbooking.model.Event;
import com.eventbooking.service.BookingService;

import java.util.List;

public class BookingServiceImpl implements BookingService {

    private BookingDao bookingDao = new BookingDaoImpl();
    private EventDao eventDao = new EventDaoImpl();

    // 🔥 FINAL BOOK EVENT LOGIC
    @Override
    public boolean bookEvent(int userId, int eventId) {

        Event event = eventDao.getEventById(eventId);

        if (event == null) return false;

        // 🔴 BLOCK COMPLETED EVENT
        if ("Completed".equalsIgnoreCase(event.getStatus())) {
            return false;
        }

        int currentBookings = bookingDao.getBookingCount(eventId);

        // 🔴 BLOCK IF FULL
        if (currentBookings >= event.getMaxSlots()) {
            return false;
        }

        return bookingDao.createBooking(userId, eventId);
    }

    // 🔥 GET COUNT
    @Override
    public int getBookingCount(int eventId) {
        return bookingDao.getBookingCount(eventId);
    }

    @Override
    public List<Booking> getUserBookings(int userId) {
        return bookingDao.getBookingsByUser(userId);
    }

    @Override
    public boolean cancelBooking(int bookingId) {
        return bookingDao.cancelBooking(bookingId);
    }
}