package com.eventbooking.daoimpl;

import com.eventbooking.dao.EventDao;
import com.eventbooking.model.Event;
import com.eventbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDaoImpl implements EventDao {

    @Override
    public List<Event> getAllEvents() {
        return searchEvents("", "", "");
    }

    // 🔥 ADVANCED FILTER (FIXED)
    @Override
    public List<Event> searchEvents(String category, String status, String date) {

        List<Event> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM events WHERE 1=1";

            if (category != null && !category.isEmpty()) {
                sql += " AND category = ?";
            }

            if (date != null && !date.isEmpty()) {
                sql += " AND DATE(start_date) >= ?";
            }

            PreparedStatement ps = con.prepareStatement(sql);

            int index = 1;

            if (category != null && !category.isEmpty()) {
                ps.setString(index++, category);
            }

            if (date != null && !date.isEmpty()) {
                ps.setString(index++, date);
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Event e = new Event();

                e.setId(rs.getInt("id"));
                e.setTitle(rs.getString("title"));
                e.setCategory(rs.getString("category"));
                e.setMaxSlots(rs.getInt("max_slots"));

                Timestamp start = rs.getTimestamp("start_date");
                Timestamp end = rs.getTimestamp("end_date");

                if (start != null) {
                    e.setStartDate(start.toLocalDateTime());
                }
                if (end != null) {
                    e.setEndDate(end.toLocalDateTime());
                }

                list.add(e);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 🔥 GET EVENT BY ID (FIXED)
    @Override
    public Event getEventById(int id) {

        Event e = null;

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM events WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                e = new Event();

                e.setId(rs.getInt("id"));
                e.setTitle(rs.getString("title"));
                e.setCategory(rs.getString("category"));
                e.setMaxSlots(rs.getInt("max_slots"));

                // Dates
                Timestamp start = rs.getTimestamp("start_date");
                Timestamp end = rs.getTimestamp("end_date");

                if (start != null) {
                    e.setStartDate(start.toLocalDateTime());
                }

                if (end != null) {
                    e.setEndDate(end.toLocalDateTime());
                }

                // ❌ REMOVED:
                // e.setStatus(rs.getString("status"));
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return e;
    }
}