package com.planr.servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.planr.model.Event;
import com.planr.service.EventPageService;

@WebServlet("/EventPageServlet")
public class EventPageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public EventPageServlet() {
        super();
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int eventId = Integer.parseInt(request.getParameter("eventId"));

        // Assuming you have an EventService to fetch the event details
        EventPageService eventPageService = new EventPageService();
        Event event = eventPageService.getEventById(eventId);
        
        if (event != null) {
             
            request.setAttribute("event", event);

            RequestDispatcher dispatcher = request.getRequestDispatcher("/Reservation/Reservation.jsp");
            dispatcher.forward(request, response);
        }
        
        //DEBUG:
        //System.out.print(eventId);
	}

}
