<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.planr.model.Event" %>
<%@ page import="com.planr.model.RegisteredUser" %>
<%
	Event event = (Event) request.getAttribute("event");
%>
<%
	RegisteredUser loggedInUser = (RegisteredUser) session.getAttribute("loggedInUser");
%>
    
<!DOCTYPE html>

<html>
<head>
<meta charset="ISO-8859-1">
<title>Reservation</title>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;500;700&display=swap" rel="stylesheet">
<style>
/* General styling for the form container */
form {
    width: 50%;
    margin: 50px auto;
    background-color: #f9f9f9;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
 
}

/* Styling the form labels */
form label {
    font-weight: bold;
    margin-bottom: 10px;
    display: inline-block;
    font-family: Arial, sans-serif;
    font-size: 14px;
    font-family: 'Montserrat', sans-serif;
}

/* Styling for the input fields */
form input[type="text"],
form input[type="number"],
form input[type="date"] {
    width: 100%;
    padding: 10px;
    margin: 10px 0 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
    box-sizing: border-box;
    font-size: 14px;
    font-family: 'Montserrat', sans-serif;
}

/* Button styling */
form input[type="submit"] {
    background-color: #4CAF50;
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 16px;
    font-family: 'Montserrat', sans-serif;
    width: 100%;
    transition: background-color 0.3s ease;
}

/* Button hover effect */
form input[type="submit"]:hover {
    background-color: #45a049;
}

/* Form layout adjustments for smaller screens */
@media (max-width: 768px) {
    form {
        width: 90%;
    }
}

</style>
</head>
<body>
<form action="ReservationInsert" method="post">
<!--     <label for="eventId">Event ID:</label>
    <input type="number" id="eventId" name="eventId" required><br> -->
	<input type="hidden" name="eventId" value="<%= event.getEventId() %>" />
	
	<input type="hidden" name="userId" value="<%= loggedInUser.getUserId() %>" />
	
    <label for="firstName">First Name:</label>
    <input type="text" id="firstName" name="firstName" value="<%= loggedInUser.getFirstname() %>" required><br>

    <label for="eventName">Event Name:</label>
    <input type="text" id="eventName" name="eventName" value="<%= event.getEventName() %>" required><br>

    <label for="eventLocation">Event Location:</label>
    <input type="text" id="eventLocation" name="eventLocation" value="<%= event.getEventLocation() %>" required><br>

    <label for="eventPrice">Event Price:</label>
    <input type="number" id="eventPrice" name="eventPrice" step="0.01" value="<%= event.getEventPrice() %>" required><br>

    <label for="reservationDate">Reservation Date:</label>
    <input type="date" id="reservationDate" name="reservationDate" required><br>
    
 	
    <input type="hidden" id="status" name="status" value="0" required><br>
    <input type="submit" value="Reserve">
</form>
<script>
var today = new Date().toISOString().split('T')[0];
document.getElementById('reservationDate').setAttribute('min', today);
</script>
</body>
</html>