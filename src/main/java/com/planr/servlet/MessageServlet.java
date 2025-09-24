package com.planr.servlet;

import jakarta.servlet.RequestDispatcher;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import com.planr.model.Message;
import com.planr.util.CommonConstants;
import com.planr.util.dbConnection;

@WebServlet("/MessageServlet")

public class MessageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public MessageServlet() {
        super();
        
    }


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String role = request.getParameter("role").toString();
		int userId = Integer.parseInt(request.getParameter("userId"));
		int adminId = Integer.parseInt(request.getParameter("adminId"));
		String msg = request.getParameter("messageText").toString();

		Message message = new Message();
		
		message.setUserId(userId);
		message.setAdminId(adminId);
		
		if(role.equals("REGISTEREDUSER") && role != null) {		
			message.setUserMessage(msg);	
		} else if(role.equals("ADMIN") && role != null) { 
			message.setAdminMessage(msg);	
		}
		
		Connection connection = null;
        PreparedStatement preparedStatement = null;
        
        if(role.equals("REGISTEREDUSER") && role != null) { //if role is user
        	
        	try {
            	
        		connection = dbConnection.getConnection(); // Use dbConnection to get the connection
        		
                //Check if the user is an Administrator

                String messageSql = "INSERT INTO messages (userId, adminId, userMessage, adminMessage) VALUES (?, ?, ?, ?)";
                preparedStatement = connection.prepareStatement(messageSql, Statement.RETURN_GENERATED_KEYS);
                
                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_ONE, userId);
                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_TWO, adminId);
                preparedStatement.setString(CommonConstants.COLUMN_INDEX_THREE, message.getUserMessage());
                preparedStatement.setString(CommonConstants.COLUMN_INDEX_FOUR, ""); // Alternatively, if you prefer an empty string:
                
                
                // Execute the query
                preparedStatement.executeUpdate();
                
                ResultSet rs = preparedStatement.getGeneratedKeys(); // Retrieve generated messageId
                if (rs.next()) {
                    int generatedMessageId = rs.getInt(1); // Get the generated message ID
                    message.setMessageId(generatedMessageId); // Store it in the Message object
                    
                } 
                
                HttpSession session = request.getSession();
        		session.setAttribute("message", message);
        		
                RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/UserProfile/UserChat.jsp");
                dispatcher.forward(request, response);
                
           	
           } catch (Exception e) {
           		e.printStackTrace();
           }
        	
        } else if(role.equals("ADMIN") && role != null){ //if role is admin
        	
        	try {
	
        		connection = dbConnection.getConnection(); // Use dbConnection to get the connection

                //Check if the user is an Administrator
                String messageSql = "UPDATE messages SET adminMessage = ? WHERE adminId = ? and messageId = ?";
                preparedStatement = connection.prepareStatement(messageSql);
                
                int passedMessageId = Integer.parseInt(request.getParameter("messageId")); //Message id from user's message
                message.setMessageId(passedMessageId);
                
                preparedStatement.setString(CommonConstants.COLUMN_INDEX_ONE, message.getAdminMessage());
                
                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_THREE, message.getAdminId());
                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_FOUR, message.getMessageId());
                
                // Execute the query
                preparedStatement.executeUpdate();
                
                RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/Admin/AdminChat.jsp");
                dispatcher.forward(request, response);
                
           	
           } catch (Exception e) {
           		e.printStackTrace();
           }
        	
        } else {
        	
        	RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/Authentication/Login.jsp");
            dispatcher.forward(request, response);
        	
        }

	}

}
