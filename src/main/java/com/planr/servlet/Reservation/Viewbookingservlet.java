package com.planr.servlet.Reservation;

import java.io.IOException;

import java.io.PrintWriter;
import java.util.List;

import com.planr.model.Reservation;
import com.planr.service.ReservationService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


 

/**
 * Servlet implementation class Viewbookingservlet
 */
@WebServlet("/Viewbookingservlet")
public class Viewbookingservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Viewbookingservlet() {
        super();
        // TODO Auto-generated constructor stub
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String firstname = request.getParameter("firstname");

        // Retrieve booking records based on firstname
        List<Reservation> reservations = ReservationService.getBookingDetailsByFirstName(firstname);

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        out.println("<html><body>");

        if (reservations != null && !reservations.isEmpty()) {
            String status = reservations.get(0).getStatus();

            if ("1".equals(status)) {
                request.setAttribute("message", "Booking approval has been successful.");
                request.setAttribute("reservations", reservations);
            } else if ("0".equals(status)) {
                request.setAttribute("message", "Booking approval rejected.");
            }
        } else {
            request.setAttribute("message", "No booking found for the given name.");
        }

        // Forward to a JSP page to display the result
        RequestDispatcher dis = request.getRequestDispatcher("reservationdetails.jsp");
        dis.forward(request, response);
    }

}
