package com.planr.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.planr.model.Event;
import com.planr.util.CommonConstants;
import com.planr.util.dbConnection;

public class EventPageService {
	
	private static Connection connection;
	private PreparedStatement preparedStatement;
	
	public ArrayList<Event> getEvents(){
			
			ArrayList<Event> eventList = new ArrayList<Event>();
			
			try {
		
				connection = dbConnection.getConnection(); // Use dbConnection to get the connection
				
				// Query to check the user's password
				String sql = "SELECT * FROM event";
				preparedStatement = connection.prepareStatement(sql);
				
				ResultSet rs = preparedStatement.executeQuery();
					
					while(rs.next()) {
						
						Event event = new Event();
						
						event.setEventId(rs.getInt(CommonConstants.COLUMN_INDEX_ONE));
						event.setEventImage(rs.getString(CommonConstants.COLUMN_INDEX_TWO));
						event.setEventName(rs.getString(CommonConstants.COLUMN_INDEX_THREE));
						event.setEventLocation(rs.getString(CommonConstants.COLUMN_INDEX_FOUR));
						event.setEventPrice(rs.getString(CommonConstants.COLUMN_INDEX_FIVE));
						
						eventList.add(event); //Add to ArrayList
						
					}		
				
			} catch (Exception e) {
				e.printStackTrace();
			} finally {
				try {
					if (preparedStatement != null) preparedStatement.close();
					if (connection != null) connection.close();
				} catch (Exception e) {
					e.printStackTrace();
				}
			}
			
			
			return eventList;
		}
	
	public Event getEventById(int eventId) {
		
		Event event = null;
		
		try {
			
			connection = dbConnection.getConnection(); // Use dbConnection to get the connection
			
			// Query to check the user's password
			String sql = "SELECT * FROM event where eventId = ?";
			preparedStatement = connection.prepareStatement(sql);
			
			 preparedStatement.setInt(CommonConstants.COLUMN_INDEX_ONE, eventId);
	         
			
			ResultSet rs = preparedStatement.executeQuery();
				
				while(rs.next()) {
					
					event = new Event();
					
					event.setEventId(rs.getInt(CommonConstants.COLUMN_INDEX_ONE));
					event.setEventImage(rs.getString(CommonConstants.COLUMN_INDEX_TWO));
					event.setEventName(rs.getString(CommonConstants.COLUMN_INDEX_THREE));
					event.setEventLocation(rs.getString(CommonConstants.COLUMN_INDEX_FOUR));
					event.setEventPrice(rs.getString(CommonConstants.COLUMN_INDEX_FIVE));	
				}		
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (preparedStatement != null) preparedStatement.close();
				if (connection != null) connection.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		return event;
		
	}
}
