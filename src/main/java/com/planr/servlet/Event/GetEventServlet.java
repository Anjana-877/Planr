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


@WebServlet("/GetEventServlet")
public class GetEventServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		List <Event> allEvents = EventController.getAllEvent();
			
		request.setAttribute("allEvents", allEvents);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("/Admin/AdminEventDisplay.jsp");
		dispatcher.forward(request, response);
		
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		
		doGet(request, response);
		
	}
}
