package com.planr.servlet.Reservation;

import java.io.IOException;
import java.util.List;

import com.planr.model.Reservation;
import com.planr.service.ReservationService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Reservationviewservlet")
public class Reservationviewservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */

    public Reservationviewservlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        handleRequest(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        handleRequest(request, response);
    }

    private void handleRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            List<Reservation> reservation = ReservationService.getbookingDetails();
            request.setAttribute("Reservation", reservation);
        } catch(Exception e) {
            e.printStackTrace();
            System.out.println("Reservation servlet is not connected!");
        }
        RequestDispatcher dis = request.getRequestDispatcher("/Admin/AdminBooking.jsp");
        dis.forward(request, response);
    }
}
