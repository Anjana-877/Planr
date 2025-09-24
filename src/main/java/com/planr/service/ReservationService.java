package com.planr.service;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.planr.model.Reservation;
import com.planr.util.dbConnection;





public class ReservationService {
	public static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    
    public static boolean insertReservation(int eventId, String firstName, String eventName, String eventLocation, String eventPrice, String reservationDate, String status, int userId) {
        boolean isSuccess = false;

        try {
            con = dbConnection.getConnection();
            stmt = con.createStatement();

            //String sql = "INSERT INTO reservations VALUES (0, '" + eventId + "', '" + firstName + "', '" + eventName + "', '" + eventLocation + "', '" + eventPrice + "', '" + reservationDate + "', '" + status + "')";
            //int rs = stmt.executeUpdate(sql);
            
            String sql = "INSERT INTO reservations (idreservation, eventId, firstname, eventName, eventLocation, eventPrice, reservationdate, status, userId) VALUES (0, '" 
                    + eventId + "', '" + firstName + "', '" + eventName + "', '" + eventLocation + "', '" + eventPrice + "', '" 
                    + reservationDate + "', '" + status + "', '" + userId + "')";
            int rs = stmt.executeUpdate(sql);

            if (rs > 0) {
                isSuccess = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }
	
    public static List<Reservation> getbookingDetails() {
        ArrayList<Reservation> reservations = new ArrayList<>();

        try {
            con = dbConnection.getConnection();
            String sql = "SELECT * FROM reservations";
            stmt = con.createStatement();
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int reservationId = rs.getInt("idreservation");
                int eventId = rs.getInt("eventId");
                String firstName = rs.getString("firstname");
                String eventName = rs.getString("eventName");
                String eventLocation = rs.getString("eventLocation");
                String eventPrice = rs.getString("eventPrice");
                String reservationDate = rs.getString("reservationdate");
                String status = rs.getString("status");
                int userId = rs.getInt("userId");

                Reservation reservation = new Reservation(reservationId, eventId, firstName, eventName, eventLocation, eventPrice, reservationDate, status, userId);
                reservations.add(reservation);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return reservations;
    }
	
	 public static boolean deletebooking(String reservationId) {
			
			int convId = Integer.parseInt(reservationId);
			boolean isSuccess = false;
			    	
			    	try {
			    		
			    		con = dbConnection.getConnection();
			    		String sql = "delete from reservations where idreservation='"+convId+"'";
			    		 stmt = con.createStatement();
			    		
			    		int r = stmt.executeUpdate(sql);//executeUpdate method is use for insert, update, delete
			    		
			    		if (r > 0) {
			    			isSuccess = true;
			    		}
			    		else {
			    			isSuccess = false;
			    		}
			    		
			    	}
			    	catch (Exception e) {
			    		e.printStackTrace();
			    	}
					
					
					return isSuccess;
				}
	 
	 public static Reservation getReservationById(int id) {
		    Reservation reservation = null;
		    PreparedStatement pstmt = null;
		    ResultSet rs = null;

		    try {
		        con = dbConnection.getConnection();
		        String sql = "SELECT * FROM reservations WHERE idreservation=?";
		        pstmt = con.prepareStatement(sql);
		        pstmt.setInt(1, id);
		        rs = pstmt.executeQuery();

		        if (rs.next()) {
		            reservation = new Reservation(
		                rs.getInt("idreservation"),
		                rs.getInt("eventId"),
		                rs.getString("firstname"),
		                rs.getString("eventName"),
		                rs.getString("eventLocation"),
		                rs.getString("eventPrice"),
		                rs.getString("reservationdate"),
		                rs.getString("status"),
		                rs.getInt("userId")
		            );
		        }
		    } catch (SQLException e) {
		        e.printStackTrace();
		    } finally {
		        closeResources();
		    }

		    return reservation;
		}




	    // Method to update Reservation
	 public static boolean updateReservation(int idreservation, int eventId, String firstName, String eventName, String eventLocation, String eventPrice, String reservationDate, String status) {
		    boolean result = false;
		    PreparedStatement pstmt = null;

		    try {
		        con = dbConnection.getConnection();
		        String sql = "UPDATE reservations SET eventId=?, firstname=?, eventName=?, eventLocation=?, eventPrice=?, reservationdate=?, status=? WHERE idreservation=?";
		        pstmt = con.prepareStatement(sql);
		        pstmt.setInt(1, eventId);
		        pstmt.setString(2, firstName);
		        pstmt.setString(3, eventName);
		        pstmt.setString(4, eventLocation);
		        pstmt.setString(5, eventPrice);
		        pstmt.setString(6, reservationDate);
		        pstmt.setString(7, status);
		        pstmt.setInt(8, idreservation);
		        
		        System.out.println("Update called");

		        int rowsUpdated = pstmt.executeUpdate();
		        if (rowsUpdated > 0) {
		            result = true;
		        }
		    } catch (SQLException e) {
		        e.printStackTrace();
		    } finally {
		        closeResources();
		    }

		    return result;
		}
	 
	 
	 public static List<Reservation> getBookingDetailsByFirstName(String firstname) {
		    List<Reservation> reservations = new ArrayList<>();
		    PreparedStatement pstmt = null;
		    ResultSet rs = null;

		    try {
		        con = dbConnection.getConnection();
		        String sql = "SELECT * FROM reservations WHERE firstname=?";
		        pstmt = con.prepareStatement(sql);
		        pstmt.setString(1, firstname);

		        rs = pstmt.executeQuery();

		        while (rs.next()) {
		            int reservationId = rs.getInt("idreservation");
		            int eventId = rs.getInt("eventId");
		            String eventName = rs.getString("eventName");
		            String eventLocation = rs.getString("eventLocation");
		            String eventPrice = rs.getString("eventPrice");
		            String reservationDate = rs.getString("reservationdate");
		            String status = rs.getString("status");
		            int userId= rs.getInt("userId");

		            Reservation reservation = new Reservation(
		                reservationId, eventId, firstname, eventName, eventLocation, eventPrice, reservationDate,status, userId
		            );
		            reservation.setStatus(status);
		            reservations.add(reservation);
		        }
		    } catch (SQLException e) {
		        e.printStackTrace();
		    } finally {
		        closeResources();
		    }

		    return reservations;
		}

	 // Method to close resources
	    private static void closeResources() {
	        try {
	            if (rs != null) rs.close(); // Close ResultSet
	            if (stmt != null) stmt.close(); // Close PreparedStatement
	            if (con != null) con.close(); // Close Connection
	        } catch (SQLException e) {
	            e.printStackTrace(); // Handle closing exceptions
	        }
	    }
	    
	    //Get User cart
	    public static List<Reservation> getReservationsByUserId(int userId) {
	        List<Reservation> reservations = new ArrayList<>();
	        Connection con = null;
	        PreparedStatement pstmt = null;
	        ResultSet rs = null;

	        try {
	            // Get a connection to the database
	            con = dbConnection.getConnection();
	            // Prepare the SQL query
	            String sql = "SELECT * FROM reservations WHERE userId = ?";
	            pstmt = con.prepareStatement(sql);
	            pstmt.setInt(1, userId);
	            
	            // Execute the query
	            rs = pstmt.executeQuery();
	            
	            // Process the result set
	            while (rs.next()) {
	                Reservation reservation = new Reservation();
	                
	                reservation.setReservationId(rs.getInt("idreservation"));
	                reservation.setEventId(rs.getInt("eventId"));
	                reservation.setFirstName(rs.getString("firstname"));
	                reservation.setEventName(rs.getString("eventName"));
	                reservation.setEventLocation(rs.getString("eventLocation"));
	                reservation.setEventPrice(rs.getString("eventPrice"));
	                reservation.setReservationDate(rs.getString("reservationdate"));
	                reservation.setStatus(rs.getString("status"));
	                reservation.setUserId(rs.getInt("userId")); // Assuming you have a userId field in Reservation
	                
	                reservations.add(reservation);
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        } finally {
	            // Clean up resources
	            try {
	                if (rs != null) rs.close();
	                if (pstmt != null) pstmt.close();
	                if (con != null) con.close();
	            } catch (SQLException e) {
	                e.printStackTrace();
	            }
	        }
	        
	        return reservations;
	    }
	    
}