package com.planr.servlet.Reservation;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.planr.model.Reservation;
import com.planr.service.ReservationService;
 
@WebServlet("/ReservationCart")

public class ReservationCartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
 
    public ReservationCartServlet() {
        super();
        // TODO Auto-generated constructor stub
    }
 
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userIdStr = request.getParameter("userId");  // Get userId from the form submission

        try {
            int userId = Integer.parseInt(userIdStr);  // Parse the userId
            List<Reservation> reservations = ReservationService.getReservationsByUserId(userId);  // Fetch reservations
            
            request.setAttribute("reservations", reservations);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/UserProfile/Cart.jsp"); 
            dispatcher.forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect("../error.jsp");  // Handle parsing error (in case userId is invalid)
            e.printStackTrace();
        }
    }
}
