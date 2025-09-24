<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%-- <%@ page import="com.reservation.Reservation" %> --%>
<%@ page import="com.planr.model.Reservation" %>
<%-- <%@ page import="model.ReservationDBUtil" %> --%>
<%@ page import="com.planr.service.ReservationService" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Update Reservation</title>
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;700&display=swap" rel="stylesheet"> <!-- Import Montserrat -->
   
    <style>
    form {
    max-width: 500px;
    margin: 0 auto;
    background-color: #f7f7f7;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    font-family: 'Montserrat', sans-serif;
}

form label {
    display: block;
    font-weight: bold;
    margin-bottom: 5px;
    color: #333;
}

form input[type="text"],
form input[type="number"],
form input[type="date"],
form input[type="time"],
form select {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 5px;
    box-sizing: border-box;
    font-size: 14px;
    font-family: 'Montserrat', sans-serif;
}

form input[type="text"]:focus,
form input[type="number"]:focus,
form input[type="date"]:focus,
form input[type="time"]:focus,
form select:focus {
    border-color: #007bff;
    outline: none;
    box-shadow: 0 0 5px rgba(0, 123, 255, 0.3);
    font-family: 'Montserrat', sans-serif;
}

form button[type="submit"] {
    background-color: #007bff;
    color: #fff;
    padding: 10px 15px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 16px;
    transition: background-color 0.3s ease;
    font-family: 'Montserrat', sans-serif;
    width: 100%;
}

form button[type="submit"]:hover {
    background-color: #0056b3;
}

form input[type="hidden"] {
    display: none;
}
    
    </style>
</head>
<body>
    
    <form action="Reservationupdateservlet" method="post">
    <h2>Update Reservation</h2>
        <input type="hidden" name="idreservation" value="${reservation.reservationId}" />
        <input type="hidden" name="userId" value="${reservation.userId}" />

        <label for="eventId">Event ID</label>
        <input type="number" id="eventId" name="eventId" value="${reservation.eventId}" readonly />

        <label for="firstName">First Name</label>
        <input type="text" id="firstName" name="firstName" value="${reservation.firstName}" readonly />

        <label for="eventName">Event Name</label>
        <input type="text" id="eventName" name="eventName" value="${reservation.eventName}" readonly />

        <label for="eventLocation">Event Location</label>
        <input type="text" id="eventLocation" name="eventLocation" value="${reservation.eventLocation}" readonly />

        <label for="eventPrice">Event Price</label>
        <input type="text" id="eventPrice" name="eventPrice" value="${reservation.eventPrice}" readonly />

        <label for="reservationDate">Reservation Date</label>
        <input type="date" id="reservationDate" name="reservationDate" value="${reservation.reservationDate}" required />
        
        
        
		<select id="status" name="status">
        <option value="0" ${reservation.status == '0' ? 'selected' : ''}>Reject</option>
        <option value="1" ${reservation.status == '1' ? 'selected' : ''}>Available</option>
    </select>
        <button type="submit">Update Reservation</button>
    </form>
</body>
</html>
