package com.planr.servlet.UserServlet;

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

import com.planr.model.Admin;
import com.planr.model.RegisteredUser;
import com.planr.util.CommonConstants;
import com.planr.util.dbConnection;

@WebServlet("/Authentication/LogIn")
public class LogInServlet extends HttpServlet {
	
	private static final long serialVersionUID = 1L;

    public LogInServlet() {
        super();
        
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String email = request.getParameter("email");
        String password = request.getParameter("password");

        Connection connection = null;
        PreparedStatement preparedStatement = null;
        ResultSet resultSet = null;
        
      
        try {
        	
            connection = dbConnection.getConnection(); // Use dbConnection to get the connection
            
            
            //Check if the user is an Administrator
            String adminSql = "SELECT * FROM admin WHERE email = ? AND password = ?";
            preparedStatement = connection.prepareStatement(adminSql);
            
            preparedStatement.setString(CommonConstants.COLUMN_INDEX_ONE, email);
            preparedStatement.setString(CommonConstants.COLUMN_INDEX_TWO, password);
            
            resultSet = preparedStatement.executeQuery();
            
            if (resultSet.next()) {
            	
            	Admin admin = new Admin();
            	
            	admin.setAdminId(resultSet.getInt("id"));
            	admin.setFirstname(resultSet.getString("firstname"));
            	admin.setLastname(resultSet.getString("lastname"));
            	admin.setPhone(resultSet.getString("phone"));
            	admin.setPosition(resultSet.getString("position"));
            	admin.setBranchName(resultSet.getString("branchName"));
            	admin.setAdminType(resultSet.getString("adminType"));
            	admin.setEmail(resultSet.getString("email"));
            	admin.setPassword(resultSet.getString("password"));
            	
            	
                // Administrator found, create an Administrator session and redirect to Administrator dashboard
                HttpSession session = request.getSession();
                session.setAttribute("admin", admin);
                
                //DEBUG:
                //System.out.println("Admin login successful for: " + email);

                session.setAttribute("AdminLoginMessage", "Admin Login Successful.");
                response.sendRedirect(request.getContextPath() + "/AdminDashboardServlet"); 
                
            } else {             
                
                //If not Administrator, check regular users  
                String sql = "SELECT * FROM registered_user WHERE email = ? AND password = ?";
                preparedStatement = connection.prepareStatement(sql);
                
                preparedStatement.setString(CommonConstants.COLUMN_INDEX_ONE, email);
                preparedStatement.setString(CommonConstants.COLUMN_INDEX_TWO, password);
                
                //DEBUG:
                //System.out.println("Email input: " + email);
                //System.out.println("Password input: " + password);
                
                resultSet = preparedStatement.executeQuery();
                
                // Check if query result is found
                if (resultSet.next()) {
                    RegisteredUser loggedInUser = new RegisteredUser();
                    
                    loggedInUser.setUserId(resultSet.getInt("id"));
                    loggedInUser.setFirstname(resultSet.getString("firstname"));
                    loggedInUser.setLastname(resultSet.getString("lastname"));
                    loggedInUser.setAddress(resultSet.getString("address"));
                    loggedInUser.setPhone(resultSet.getString("phone"));
                    loggedInUser.setCity(resultSet.getString("city"));
                    loggedInUser.setOccupation(resultSet.getString("occupation"));
                    loggedInUser.setEmail(resultSet.getString("email"));
                    loggedInUser.setPassword(resultSet.getString("password"));

                    // Store the user object in the session
                    HttpSession session = request.getSession();
                    session.setAttribute("loggedInUser", loggedInUser);

                    //Debug: Log the success on the server
                    //System.out.println("User login successful for: " + email);
                    
                    request.setAttribute("loginMessage", "Login Successfully.");
                    
                    RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/UserProfile/DashBoard.jsp");
                    dispatcher.forward(request, response);
                    return;
                    
                } else {
                	
                    // Log failure and handle incorrect credentials
                	//DEBUG:
                    //System.out.println("Invalid login attempt for: " + email);

                    response.getWriter().println("Invalid login attempt, user not found.");
                    
                    request.setAttribute("loginMessage", "Invalid Email or Password.");

                    RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/Authentication/Login.jsp");
                    dispatcher.forward(request, response);
                }//end registeredUser
            	
            }//end if
     
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
          
	}

}
