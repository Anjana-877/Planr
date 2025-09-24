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




@WebServlet("/Authentication/SignUp")
public class SignUpServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public SignUpServlet() {
        super();
    }
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.setContentType("text/html");
		
		RegisteredUser registeredUser = new RegisteredUser();
				
		registeredUser.setFirstname(request.getParameter("firstname"));
		registeredUser.setLastname(request.getParameter("lastname"));
		registeredUser.setAddress(request.getParameter("address"));
		registeredUser.setPhone(request.getParameter("phone"));
		registeredUser.setCity(request.getParameter("city"));
		registeredUser.setOccupation(request.getParameter("occupation"));
		registeredUser.setEmail(request.getParameter("email"));
		registeredUser.setPassword(request.getParameter("password"));
			
		IUserService iUserService = new UserServiceImpl();
		iUserService.createUser(registeredUser);
		
		HttpSession session = request.getSession();
		session.setAttribute("loggedInUser", registeredUser);
		
		request.setAttribute("newAccount", "Account Created Successfully.");
						
		RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/UserProfile/DashBoard.jsp");
		dispatcher.forward(request, response);
 
	}

}
