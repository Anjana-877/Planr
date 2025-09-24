package com.planr.model;

public class Event {
	
	int eventId;
	String eventImage;
	String eventName;
	String eventLocation;
	String eventPrice;
	
	public Event() {
		
	}
	
	
	public Event(int eventId, String eventImage, String eventName, String eventLocation, String eventPrice) {
		super();
		this.eventId = eventId;
		this.eventImage = eventImage;
		this.eventName = eventName;
		this.eventLocation = eventLocation;
		this.eventPrice = eventPrice;
	}
	public int getEventId() {
		return eventId;
	}
	public void setEventId(int eventId) {
		this.eventId = eventId;
	}
	public String getEventImage() {
		return eventImage;
	}
	public void setEventImage(String eventImage) {
		this.eventImage = eventImage;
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
	
	
	
}
