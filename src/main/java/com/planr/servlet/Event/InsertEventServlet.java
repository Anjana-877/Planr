package com.planr.servlet.Event;

import java.io.IOException;

import com.planr.service.EventController;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse; 




@WebServlet("/Admin/InsertEventServlet")
public class InsertEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String eventImage = request.getParameter("eventImage");
		String eventName = request.getParameter("eventName");
		String eventLocation = request.getParameter("eventLocation");
		String eventPrice = request.getParameter("eventPrice");
		
		boolean isTrue;
		
		isTrue = EventController.insertdata(eventImage, eventName, eventLocation, eventPrice);
		
		if(isTrue == true) {
			
			request.setAttribute("AddEventMessage", "Event Added Successfully!");
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("/Admin/AdminAddEvent.jsp");
	        dispatcher.forward(request, response);
		}
		
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request,response);
			
		}

	}

}
