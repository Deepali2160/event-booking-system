package com.eventbooking.dao;

import com.eventbooking.model.Booking;

import java.util.List;

public interface BookingDao {

    // 🔥 total bookings for event
    int getBookingCount(int eventId);

    // 🔥 UPDATED: userId added
    boolean createBooking(int userId, int eventId);
    List<Booking> getBookingsByUser(int userId);

    boolean cancelBooking(int bookingId);
}