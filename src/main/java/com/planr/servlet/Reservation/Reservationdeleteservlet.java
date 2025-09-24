package com.planr.servlet.Reservation;

import java.io.IOException;



import com.planr.service.ReservationService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;



@WebServlet("/Reservationdeleteservlet")
public class Reservationdeleteservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public Reservationdeleteservlet() {
        super();

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String reservationId = request.getParameter("reservationId"); // Get the booking ID from the request
        boolean isTrue;

        // Call the database utility method to delete the booking
        isTrue = ReservationService.deletebooking(reservationId);

        if (isTrue) {
            //request.getSession().invalidate(); // Optionally invalidate the session
            // Redirect with success message
        	
        	
//            response.setContentType("text/html");
//            PrintWriter out = response.getWriter();
//            out.println("<html><body>");
//            out.println("<script type='text/javascript'>");
//            out.println("alert('Delete Reservation.');");
//            out.println("window.location.href='Reservationviewservlet?';"); // Redirect to the booking page
//            out.println("</script>");
//            out.println("</body></html>");
            
            request.setAttribute("ReservationDeleted", "Reservation Deleted Successfully!");


            
            RequestDispatcher dispatcher = request.getRequestDispatcher("/Reservationviewservlet");
            dispatcher.forward(request, response);
            
        } else {
            // If deletion fails, show an error message
//            response.setContentType("text/html");
//            PrintWriter out = response.getWriter();
//            out.println("<html><body>");
//            out.println("<script type='text/javascript'>");
//            out.println("alert('Cannot delete Reservation.');");
//            out.println("window.location.href='Reservationviewservlet?';"); // Redirect back to booking details
//            out.println("</script>");
//            out.println("</body></html>");
            
            
            //HttpSession session = request.getSession(); // Obtain the session
            //session.setAttribute("ReservationDelete", "Reservation Delete Unsuccessfull!");
            //response.sendRedirect(request.getContextPath() + "/Reservationviewservlet");
            
            request.setAttribute("ReservationDeleted", "Reservation Deleted Unsuccessfully!");
            
            
            RequestDispatcher dispatcher = request.getRequestDispatcher("/Reservationviewservlet");
            dispatcher.forward(request, response);
        }
    }

	

}
