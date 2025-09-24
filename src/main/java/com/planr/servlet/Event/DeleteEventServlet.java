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


@WebServlet("/Admin/DeleteEventServlet")
public class DeleteEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		String eventId = request.getParameter("eventId");
		boolean isTrue;
		isTrue =  EventController.deletedata(eventId);
		if(isTrue == true) {
			
			request.setAttribute("DeleteEvent", "Event Deleted Successfully!");
            
			RequestDispatcher dispatcher = request.getRequestDispatcher("../GetEventServlet");
            dispatcher.forward(request, response);
		}
		
		else {
			
			List<Event> eventDeatails = EventController.getById(eventId);
			request.setAttribute("eventDeatails", eventDeatails);
			
			RequestDispatcher dispacher = request.getRequestDispatcher("wrong.jsp");
			dispacher.forward(request, response);
			
		}
		
		
		
	}

}
