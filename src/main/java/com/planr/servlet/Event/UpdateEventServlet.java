package com.planr.servlet.Event;

import java.io.IOException;

import java.util.List;

import com.planr.model.Event;
import com.planr.service.EventController;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse; 


@WebServlet("/Admin/UpdateEventServlet")
public class UpdateEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

 
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String eventId= request.getParameter("eventId");
		String eventImage = request.getParameter("eventImage");
		String eventName = request.getParameter("eventName");
		String eventLocation = request.getParameter("eventLocation");
		String eventPrice = request.getParameter("eventPrice");
		
		boolean isTrue;
		isTrue = EventController.updatedata(eventId,eventImage, eventName, eventLocation, eventPrice);
	
        if(isTrue == true) {
        	
        	List<Event> eventdetails = EventController.getById(eventId);
        	request.setAttribute("eventdeatails",eventdetails);
			
        	request.setAttribute("updateEvent", "Event Updated Successfully!");
        	
        	RequestDispatcher dispatcher = request.getRequestDispatcher("../GetEventServlet");
            dispatcher.forward(request, response);
		}
		
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request,response);
			
		}
		
	}

}
