package com.planr.model;

public class Reservation {
    private int reservationId;
    private int eventId;
    private String firstName;
    private String eventName;
    private String eventLocation;
    private String eventPrice;
    private String reservationDate;
    private String status; // New variable
    private int userId;
    
    public Reservation() {
    	
    }

    // Constructor
    public Reservation(int reservationId, int eventId, String firstName, String eventName, String eventLocation, String eventPrice, String reservationDate, String status, int userId) {
        this.reservationId = reservationId;
        this.eventId = eventId;
        this.firstName = firstName;
        this.eventName = eventName;
        this.eventLocation = eventLocation;
        this.eventPrice = eventPrice;
        this.reservationDate = reservationDate;
        this.status = status; // Initialize status
        this.userId = userId;
    }

    // Getters and setters
    public int getReservationId() {
        return reservationId;
    }

    public void setReservationId(int reservationId) {
        this.reservationId = reservationId;
    }

    public int getEventId() {
        return eventId;
    }

    public void setEventId(int eventId) {
        this.eventId = eventId;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getEventName() {
        return eventName;
    }

    public void setEventName(String eventName) {
        this.eventName = eventName;
    }

    public String getEventLocation() {
        return eventLocation;
    }

    public void setEventLocation(String eventLocation) {
        this.eventLocation = eventLocation;
    }

    public String getEventPrice() {
        return eventPrice;
    }

    public void setEventPrice(String eventPrice) {
        this.eventPrice = eventPrice;
    }

    public String getReservationDate() {
        return reservationDate;
    }

    public void setReservationDate(String reservationDate) {
        this.reservationDate = reservationDate;
    }
    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}
}
