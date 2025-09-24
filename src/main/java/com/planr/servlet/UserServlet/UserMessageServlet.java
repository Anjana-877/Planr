package com.planr.servlet.UserServlet;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Statement;

import com.planr.model.Message;
import com.planr.util.CommonConstants;
import com.planr.util.dbConnection;

@WebServlet("/UserMessageServlet")
public class UserMessageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public UserMessageServlet() {
        super();

    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String role = request.getParameter("role").toString(); //Check if User

		Message userMessage = new Message();
		
		userMessage.setUserId(Integer.parseInt(request.getParameter("userId")));
		userMessage.setAdminId(Integer.parseInt(request.getParameter("adminId")));
		userMessage.setUserMessage(request.getParameter("messageText").toString());

		Connection connection = null;
        PreparedStatement preparedStatement = null;
        
        if(role.equals("REGISTEREDUSER") && role != null) { //if role is user
        	
        	try {
        		
        		connection = dbConnection.getConnection(); // Use dbConnection to get the connection
                   
                //Check if the user is an Administrator

                String messageSql = "INSERT INTO messages (userId, adminId, userMessage, adminMessage) VALUES (?, ?, ?, ?)";
                
                preparedStatement = connection.prepareStatement(messageSql, Statement.RETURN_GENERATED_KEYS);
                
                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_ONE, userMessage.getUserId());
                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_TWO, userMessage.getAdminId());
                preparedStatement.setString(CommonConstants.COLUMN_INDEX_THREE, userMessage.getUserMessage());
                preparedStatement.setString(CommonConstants.COLUMN_INDEX_FOUR, ""); // Alternatively, if you prefer an empty string:
                
                
                // Execute the query
                preparedStatement.executeUpdate();
                
//                ResultSet rs = preparedStatement.getGeneratedKeys(); // Retrieve generated messageId
//                if (rs.next()) {
//                    int generatedMessageId = rs.getInt(1); // Get the generated message ID
//                    userMessage.setMessageId(generatedMessageId); // Store it in the Message object
//                    
//                } 

                response.sendRedirect(request.getContextPath() + "/UserProfile/UserChat.jsp");
                
           	
           } catch (Exception e) {
           		e.printStackTrace();
           }
        	
        }
	}

}
