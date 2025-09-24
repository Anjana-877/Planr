package com.planr.service;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.planr.model.Event;
import com.planr.util.dbConnection;



public class EventController {
	
	
	//connect DB
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	
	//insert data function 
	
	public static boolean insertdata (String eventImage ,String eventName, String eventLocation, String eventPrice) {
		
		
		boolean isSuccess = false;
		try {
			//DB connection call
			
			con=dbConnection.getConnection(); 
			stmt=con.createStatement();
			
			//SQL QUERY
			
			String sql = "insert into event values (0,'"+eventImage+"','"+eventName+"','"+eventLocation+"','"+eventPrice+"')";
			int rs = stmt.executeUpdate(sql);
			if(rs>0) {
				
				isSuccess = true;
				
			}
			else {
				
				isSuccess = false;
			}
		}catch (Exception e) {
			
			
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//Get BY ID
	
	public static List <Event> getById (String Id){
		
		int convertedID = Integer.parseInt(Id);
		
		ArrayList <Event> event = new ArrayList<>();
		
		try {
			//DB connection
			
			con=dbConnection.getConnection(); 
			stmt=con.createStatement();
			
			//query
			
//			String sql = "select * from event where eventId '"+convertedID+"'";
			String sql = "SELECT * FROM event WHERE eventId = " + convertedID;
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				
				int eventId = rs.getInt(1);
				String eventImage = rs.getString(2);
				String eventName = rs.getString(3);
				String eventLocation = rs.getString(4);
				String eventPrice = rs.getString(5);
			
				Event ev = new Event(eventId, eventImage, eventName, eventLocation, eventPrice);
				event.add(ev);
				
			}
			
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return event;
		
	}
	
	
	//GetAll Data 
	
    public static List<Event> getAllEvent(){
    	
    	ArrayList <Event> events = new ArrayList<>();
    	
    	try {
			//DB connection
			
			con=dbConnection.getConnection(); 
			stmt=con.createStatement();
			
			//query
			
			String sql = "select * from event";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				
				int eventId = rs.getInt(1);
				String eventImage = rs.getString(2);
				String eventName = rs.getString(3);
				String eventLocation = rs.getString(4);
				String eventPrice = rs.getString(5);
			
				Event ev = new Event(eventId, eventImage, eventName, eventLocation, eventPrice);
				events.add(ev);
				
			}
			
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
	
		return events;
    	
    }
	
	//Update DB
    
    public static boolean updatedata(String eventId,String eventImage,String eventName,String eventLocation,String eventPrice) {
    	
    try {
    	//DB connection
		
		con=dbConnection.getConnection(); 
		stmt=con.createStatement();
		
		//SQL Query
		
		String sql = "update event set image='"+eventImage+"',name='"+eventName+"',location='"+eventLocation+"',price='"+eventPrice+"' "
				+"where eventId='"+eventId+"'";
		
		int rs = stmt.executeUpdate(sql);
		
		if(rs>0) {
			
			isSuccess = true;
			
		}
		else {
			
			isSuccess = false;
		}	
    	
    }
    catch(Exception e) {
		e.printStackTrace();
    
    
    }
    	return isSuccess;
    	
    }
    
    // Delete data
    
    public static boolean deletedata(String eventId) {
    	
    	int convId =  Integer.parseInt(eventId);
    	try {
    		
    		//DB connection
    		
    		con=dbConnection.getConnection(); 
    		stmt=con.createStatement();
    		
    		String sql = "delete from event where eventId='"+convId+"'";
    		
    		int rs = stmt.executeUpdate(sql);
    		
    		if(rs>0) {
    			isSuccess = true;
    			
    		}
    		else {
    			isSuccess = false;
    		}	
        	
        }
        catch(Exception e) {
    		e.printStackTrace();
        }
        	return isSuccess;
    		
    
   
    }	
    }

     





    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
 	
	

