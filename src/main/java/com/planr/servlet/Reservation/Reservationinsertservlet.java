package com.planr.servlet.Reservation;

import java.io.IOException;


//import java.io.PrintWriter;

import com.planr.service.ReservationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ReservationInsert")

public class Reservationinsertservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public Reservationinsertservlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve form data
        int eventId = Integer.parseInt(request.getParameter("eventId"));
        String firstName = request.getParameter("firstName");
        String eventName = request.getParameter("eventName");
        String eventLocation = request.getParameter("eventLocation");
        String eventPrice = request.getParameter("eventPrice");
        String reservationDate = request.getParameter("reservationDate");
        String status = request.getParameter("status");
        int userId = Integer.parseInt(request.getParameter("userId"));
        // Create a new reservation object
       

        // Insert into the database
        boolean isSuccess = ReservationService.insertReservation(eventId, firstName, eventName, eventLocation, eventPrice, reservationDate,status,userId);

        if (isSuccess) {
//        	 	response.setContentType("text/html");
//	            PrintWriter out = response.getWriter();
//	            out.println("<html><body>");
//	            out.println("<script type='text/javascript'>");
//	            out.println("alert('reservation successfull.');");
//	            out.println("window.location.href='home.jsp';"); // Redirect to the booking page
//	            out.println("</script>");
//	            out.println("</body></html>");
        	
 
        	HttpSession session = request.getSession();
            session.setAttribute("ReservationSuccessfull", "Reservation Added Successfully!");
            response.sendRedirect(request.getContextPath() + "/Events.jsp");
            
        } else {
            response.sendRedirect("error.jsp");
        }
    }

}
