package com.planr.servlet.AdminServlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.planr.service.IUserService;
import com.planr.service.UserServiceImpl;


@WebServlet("/Admin/AdminDeleteUserServlet")
public class AdminDeleteUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public AdminDeleteUserServlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve the userId from the request
        String userId = request.getParameter("userId");
        
        if (userId != null && !userId.isEmpty()) {
        	
            IUserService iUserService = new UserServiceImpl();
            
            // Call the delete method from the service to remove the user from the database
            boolean isDeleted = iUserService.deleteUserById(Integer.parseInt(userId));
            
            if (isDeleted) {
                // Redirect back to the list page with success message
                request.setAttribute("deleteUserMessage", "User Deleted Successfully!");
          
            } else {
                // If there's a failure, send an error message
                request.setAttribute("deleteUserMessage", "Failed to Delete the User. Try Again.");
            }
        }
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/Admin/AdminUsers.jsp");
        dispatcher.forward(request, response);
    }

}
