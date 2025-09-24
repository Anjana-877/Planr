package com.planr.servlet.Reservation;

import java.io.IOException;







import com.planr.model.Reservation;
import com.planr.service.ReservationService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;






/**
 * Servlet implementation class Reservationupdateservlet
 */
@WebServlet("/Reservationupdateservlet")
public class Reservationupdateservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Reservationupdateservlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
    	String idreservationStr = request.getParameter("idreservation");
    	
    	//DEBUG
        //System.out.print("w1");
        
        if (idreservationStr == null || idreservationStr.isEmpty()) {
            response.getWriter().write("Reservation ID is missing.");
            return;
        }

        try {
            int idreservation = Integer.parseInt(idreservationStr);
            Reservation reservation = ReservationService.getReservationById(idreservation);
            
            if (reservation == null) {
                response.getWriter().write("No reservation found for the given ID.");
                return;
            }

            request.setAttribute("reservation", reservation);
            request.getRequestDispatcher("/Admin/AdminReservationupdate.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.getWriter().write("Invalid reservation ID format: " + idreservationStr);
        }
    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idreservationStr = request.getParameter("idreservation");
        
        //DEBUG
        //System.out.print("w2");
        
        if (idreservationStr == null || idreservationStr.isEmpty()) {
            request.setAttribute("errorMessage", "Reservation ID is missing.");
            request.getRequestDispatcher("/Admin/AdminReservationupdate.jsp").forward(request, response);
            return;
        }

        try {
            int idreservation = Integer.parseInt(idreservationStr);
            int eventId = Integer.parseInt(request.getParameter("eventId"));
            String firstName = request.getParameter("firstName");
            String eventName = request.getParameter("eventName");
            String eventLocation = request.getParameter("eventLocation");
            String eventPrice = request.getParameter("eventPrice");
            String reservationDate = request.getParameter("reservationDate");
            String status = request.getParameter("status");
            int userId = Integer.parseInt(request.getParameter("userId"));
            


            boolean isSuccess = ReservationService.updateReservation(idreservation, eventId, firstName, eventName, eventLocation, eventPrice, reservationDate,status);
            
            if (isSuccess) {
//            	response.setContentType("text/html");
//                PrintWriter out = response.getWriter();
//                out.println("<html><body>");
//                out.println("<script type='text/javascript'>");
//                out.println("alert('Reservation updated successfully.');");
//                out.println("window.location.href='Reservationviewservlet?';"); // Redirect to the 
//                out.println("</script>");
//                out.println("</body></html>");

                
                request.setAttribute("ReservationUpdated", "Reservation Updated Successfully!");
                
                RequestDispatcher dispatcher = request.getRequestDispatcher("/Reservationviewservlet");
                dispatcher.forward(request, response);
                
            } else {
                request.setAttribute("errorMessage", "Failed to update reservation.");
                request.getRequestDispatcher("/Admin/AdminReservationupdate.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid reservation ID format: " + idreservationStr);
            request.getRequestDispatcher("/Admin/AdminReservationupdate.jsp").forward(request, response);
        }
    }


}
