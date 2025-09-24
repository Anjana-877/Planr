package com.planr.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import com.planr.model.Message;
import com.planr.model.RegisteredUser;
import com.planr.util.CommonConstants;
import com.planr.util.dbConnection;


public class MessageService {
	
	Connection connection;
	PreparedStatement preparedStatement;
	
	public ArrayList<Message> getUserMessageList(){
		
		ArrayList<Message> messageList = new ArrayList<Message>();
		
		try {
		
			connection = dbConnection.getConnection(); // Use dbConnection to get the connection
			
			// Query to get all user messages
			String sql = "SELECT * FROM messages";
			preparedStatement = connection.prepareStatement(sql);
			
			ResultSet rs = preparedStatement.executeQuery();
			
			while(rs.next()) {
				
				Message userMessage = new Message();
							
				userMessage.setMessageId(rs.getInt(CommonConstants.COLUMN_INDEX_ONE));
				userMessage.setUserId(rs.getInt(CommonConstants.COLUMN_INDEX_TWO));
				userMessage.setAdminId(rs.getInt(CommonConstants.COLUMN_INDEX_THREE));
				userMessage.setUserMessage(rs.getString(CommonConstants.COLUMN_INDEX_FOUR));
				userMessage.setAdminMessage(rs.getString(CommonConstants.COLUMN_INDEX_FIVE));
				userMessage.setTimestamp(rs.getTimestamp(CommonConstants.COLUMN_INDEX_SIX));
				
	            try {
	            	// Now fetch the user details based on the userId from the User table
		            String userDetailsQuery = "SELECT * FROM registered_user WHERE id = ?";
	            	PreparedStatement userPreparedStatement = connection.prepareStatement(userDetailsQuery);
	            	userPreparedStatement.setInt(CommonConstants.COLUMN_INDEX_ONE, userMessage.getUserId());
	            	
	            	ResultSet userRs = userPreparedStatement.executeQuery();
	            	
	            	if (userRs.next()) {
	            		
	            		RegisteredUser user = new RegisteredUser();

                        user.setFirstname(userRs.getString("firstName"));   
                        user.setLastname(userRs.getString("lastName"));
                        user.setEmail(userRs.getString("email"));
                        
                        userMessage.setRegisteredUser(user); //Pass the user object to message class
                    }
	            	
	            	
	            } catch (Exception e) {
	            	e.printStackTrace();
	            }
				
				messageList.add(userMessage); //add to array list	

			}
			
		} catch (Exception e) {
			
			e.printStackTrace();
			
		}finally {
			try {
				if (preparedStatement != null) preparedStatement.close();
				if (connection != null) connection.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		
		return messageList;
	}
	
	public ArrayList<Message> getUserInbox(int userId) {
		
	    ArrayList<Message> inboxMessageList = new ArrayList<>();
	    
	    try {

	    	connection = dbConnection.getConnection(); // Use dbConnection to get the connection
	        
	        // Query to get messages only for this specific user
	        String sql = "SELECT * FROM messages WHERE userId = ? ORDER BY timestamp ASC";
	        preparedStatement = connection.prepareStatement(sql);
	        preparedStatement.setInt(1, userId); // Set userId in the query
	        
	        ResultSet rs = preparedStatement.executeQuery();
	        
	        while (rs.next()) {
	        	
	            Message userMessageInbox = new Message();
	            
	            userMessageInbox.setMessageId(rs.getInt("messageId"));
	            userMessageInbox.setUserId(rs.getInt("userId"));
	            userMessageInbox.setAdminId(rs.getInt("adminId"));
	            userMessageInbox.setUserMessage(rs.getString("userMessage"));
	            userMessageInbox.setAdminMessage(rs.getString("adminMessage"));
	            userMessageInbox.setTimestamp(rs.getTimestamp("timestamp"));
	            
	            inboxMessageList.add(userMessageInbox);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return inboxMessageList;
	}

}
