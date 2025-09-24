package com.planr.servlet.AdminServlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.planr.util.dbConnection;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public AdminDashboardServlet() {
        super();

    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        Connection connection = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        int totalUsers = 0;
        int totalAdmins = 0;
        int totalEvents = 0;
        int totalMessages = 0;
        int totalReservations = 0;
        
        try {
            // Establish a connection to the database
            connection = dbConnection.getConnection();
            
            // Count registered users
            stmt = connection.prepareStatement("SELECT COUNT(*) FROM registered_user");
            rs = stmt.executeQuery();
            if (rs.next()) {
                totalUsers = rs.getInt(1);
            }
            rs.close();
            stmt.close();
            
            // Count admins
            stmt = connection.prepareStatement("SELECT COUNT(*) FROM admin");
            rs = stmt.executeQuery();
            if (rs.next()) {
                totalAdmins = rs.getInt(1);
            }
            rs.close();
            stmt.close();
            
            // Count events
            stmt = connection.prepareStatement("SELECT COUNT(*) FROM event");
            rs = stmt.executeQuery();
            if (rs.next()) {
                totalEvents = rs.getInt(1);
            }
            rs.close();
            stmt.close();
            
            stmt = connection.prepareStatement("SELECT COUNT(*) FROM messages");
            rs = stmt.executeQuery();
            if (rs.next()) {
            	totalMessages = rs.getInt(1);
            }
            
            // Count Reservations
            stmt = connection.prepareStatement("SELECT COUNT(*) FROM reservations");
            rs = stmt.executeQuery();
            if (rs.next()) {
            	totalReservations = rs.getInt(1);
            }
            
            // Pass the counts to the JSP page
            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("totalAdmins", totalAdmins);
            request.setAttribute("totalEvents", totalEvents);
            request.setAttribute("totalMessages", totalMessages);
            request.setAttribute("totalReservations", totalReservations);
             
            // Forward to Dashboard.jsp
            request.getRequestDispatcher("/Admin/AdminDashBoard.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
        } 
    }

}
