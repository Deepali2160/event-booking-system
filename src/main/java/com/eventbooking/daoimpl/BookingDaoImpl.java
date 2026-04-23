package com.eventbooking.daoimpl;

import com.eventbooking.dao.BookingDao;
import com.eventbooking.model.Booking;
import com.eventbooking.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BookingDaoImpl implements BookingDao {

    @Override
    public int getBookingCount(int eventId) {

        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT COUNT(*) FROM bookings WHERE event_id = ?";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, eventId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    // 🔥 UPDATED METHOD
    @Override
    public boolean createBooking(int userId, int eventId) {

        try {
            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO bookings(user_id, event_id, booking_date) VALUES (?, ?, NOW())";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, userId);
            ps.setInt(2, eventId);

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Booking> getBookingsByUser(int userId) {

        List<Booking> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT b.id, b.user_id, b.event_id, b.booking_date, " +
                    "e.title, e.category " +
                    "FROM bookings b " +
                    "JOIN events e ON b.event_id = e.id " +
                    "WHERE b.user_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Booking b = new Booking();

                b.setId(rs.getInt("id"));
                b.setUserId(rs.getInt("user_id"));
                b.setEventId(rs.getInt("event_id"));
                b.setBookingDate(rs.getTimestamp("booking_date").toLocalDateTime());
                b.setEventTitle(rs.getString("title"));
                b.setEventCategory(rs.getString("category"));

                list.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public boolean cancelBooking(int bookingId) {

        try {
            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM bookings WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, bookingId);

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}