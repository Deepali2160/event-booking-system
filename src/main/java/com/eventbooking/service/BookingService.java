package com.eventbooking.service;

import com.eventbooking.model.Booking;

import java.util.List;

public interface BookingService {

    boolean bookEvent(int userId, int eventId);

    List<Booking> getUserBookings(int userId);

    boolean cancelBooking(int bookingId);
    int getBookingCount(int eventId);
}