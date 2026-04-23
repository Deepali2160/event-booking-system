package com.eventbooking.model;

import java.time.LocalDateTime;

public class Event {

    private int id;
    private String title;
    private String category;
    private LocalDateTime startDate;
    private LocalDateTime endDate;
    private int maxSlots;

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public LocalDateTime getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDateTime startDate) {
        this.startDate = startDate;
    }

    public LocalDateTime getEndDate() {
        return endDate;
    }

    public void setEndDate(LocalDateTime endDate) {
        this.endDate = endDate;
    }

    public int getMaxSlots() {
        return maxSlots;
    }

    public void setMaxSlots(int maxSlots) {
        this.maxSlots = maxSlots;
    }

    // 🔥 AUTO STATUS (FINAL)
    public String getStatus() {

        if (startDate == null || endDate == null) {
            return "Unknown";
        }

        LocalDateTime now = LocalDateTime.now();

        if (startDate.isAfter(now)) {
            return "Upcoming";
        } else if (startDate.isBefore(now) && endDate.isAfter(now)) {
            return "Ongoing";
        } else {
            return "Completed";
        }
    }
}