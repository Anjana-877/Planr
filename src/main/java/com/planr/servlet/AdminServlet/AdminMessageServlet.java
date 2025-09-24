package com.planr.servlet.AdminServlet;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.planr.model.Message;
import com.planr.util.CommonConstants;
import com.planr.util.dbConnection;

@WebServlet("/AdminMessageServlet")
public class AdminMessageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	
	Connection connection = null;
    PreparedStatement preparedStatement = null;

    public AdminMessageServlet() {
        super();

    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		
		String role = request.getParameter("role").toString();
		int adminId = Integer.parseInt(request.getParameter("adminId"));
		int messageId = Integer.parseInt(request.getParameter("messageId"));
		String messageText = request.getParameter("messageText");
		int passedMessageId = Integer.parseInt(request.getParameter("messageId"));
		
		Message adminMessage = new Message();
		
		adminMessage.setMessageId(messageId);
		adminMessage.setAdminId(adminId);
		adminMessage.setAdminMessage(messageText);
		//Message id from user's message
        adminMessage.setMessageId(passedMessageId);
     	
        	try {
        		
        		if(role.equals("ADMIN") && role != null){
   
	                connection = dbConnection.getConnection(); // Use dbConnection to get the connection
	
	                //Check if the user is an Administrator
	                String messageSql = "UPDATE messages SET adminMessage = ? WHERE adminId = ? and messageId = ?";
	                preparedStatement = connection.prepareStatement(messageSql);
	                
	                 
	                
	                preparedStatement.setString(CommonConstants.COLUMN_INDEX_ONE, adminMessage.getAdminMessage());
	                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_TWO, adminMessage.getAdminId());
	                preparedStatement.setInt(CommonConstants.COLUMN_INDEX_THREE, adminMessage.getMessageId());
	                
	                
	                // Execute the query
	                preparedStatement.executeUpdate();
    
	                HttpSession session = request.getSession();
	                session.setAttribute("ChatMessage", "Message sent successfully");
	                
	                response.sendRedirect(request.getContextPath() + "/Admin/AdminChat.jsp");
	                
        		}    
                
           	
           } catch (Exception e) {
           		e.printStackTrace();
           }
	}

}
