package com.planr.servlet.UserServlet;

import jakarta.servlet.RequestDispatcher;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;


import com.planr.model.RegisteredUser;
import com.planr.service.IUserService;
import com.planr.service.UserServiceImpl;

@WebServlet("/UserProfile/UpdateUserServlet")

public class UpdateUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public UpdateUserServlet() {
        super();
    }

    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		
		HttpSession session = request.getSession(true);
		
		if(session != null) {
			
			// Retrieve the logged-in user's object from the session
	        RegisteredUser loggedInUser = (RegisteredUser) session.getAttribute("loggedInUser");
			
			if(loggedInUser != null) {				
			            			        						
						int loggedInUserUserID = Integer.parseInt(request.getParameter("registeredUserID"));
						
						//Assign RegisteredUserID that comes from update form ( Settings.jsp )
						loggedInUser.setUserId(loggedInUserUserID);
						
						loggedInUser.setFirstname(request.getParameter("firstname"));
						loggedInUser.setLastname(request.getParameter("lastname"));
						loggedInUser.setAddress(request.getParameter("address"));
						loggedInUser.setPhone(request.getParameter("phone"));
						loggedInUser.setCity(request.getParameter("city"));
						loggedInUser.setOccupation(request.getParameter("occupation"));
						loggedInUser.setEmail(request.getParameter("email"));
						loggedInUser.setPassword(request.getParameter("newPassword"));
						
						// Password might be optional to update
						String newPassword = request.getParameter("newPassword");
		                if (newPassword != null && !newPassword.isEmpty()) {
		                    loggedInUser.setPassword(newPassword); // Set new password if provided
		                }
						
						IUserService iUserService = new UserServiceImpl();
						iUserService.updateUser(loggedInUserUserID, loggedInUser);
						
						session = request.getSession();
						session.setAttribute("loggedInUser", loggedInUser);
						
						//Update Account
						request.setAttribute("UpdateAccount", "Account Updated Successfully");
						
						RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/UserProfile/Settings.jsp");
						dispatcher.forward(request, response);			           				
			}//end if
		}//end if	

	}//end doPost

	
	
}
