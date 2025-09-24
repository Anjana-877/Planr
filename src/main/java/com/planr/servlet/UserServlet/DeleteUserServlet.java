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


@WebServlet("/UserProfile/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public DeleteUserServlet() {
        super();
    }


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		
		HttpSession session = request.getSession(false);// Use false to prevent creating a new session
		
		if(session != null) {
			
			// Retrieve the logged-in user's object from the session, and validate if user exists
	        RegisteredUser loggedInUser = (RegisteredUser) session.getAttribute("loggedInUser");
			
			if(loggedInUser != null) {				
			            			        						
						int registeredUserIDForDeleteAcc = Integer.parseInt(request.getParameter("registeredUserIDForDeleteAcc"));
						String passwordForDeleteAcc = request.getParameter("passwordForDeleteAcc");

												
						IUserService iUserService = new UserServiceImpl();
						
						boolean isDeleted = iUserService.deleteUser(registeredUserIDForDeleteAcc, passwordForDeleteAcc);
						
						if (isDeleted) {
														
							session.invalidate(); // Invalidate the session after successful deletion
	                        // Set the message in the same session
	                        session = request.getSession(); // Re-establish the session
	                        session.setAttribute("deleteUserInfo", "Account Deleted Successfully.");
	                        

	                        
	                        response.sendRedirect(request.getContextPath() + "/index.jsp");
	                
			                
						} else {
							
			            	request.setAttribute("deleteUserInfo", "Invalid Password.");
			            	
			            	RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/UserProfile/Deactivate.jsp");
			                dispatcher.forward(request, response);

						} //end is deleted											 			           				
			}//end if
		}//end if		
	} //end doPost

}
