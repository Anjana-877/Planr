<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
<meta charset="UTF-8">
<title>Reservation</title>
</head>
<body>
Reservation Page

<h2><%= event.getEventName() %></h2>
<br>
<h2><%= event.getEventPrice() %></h2>
<br>
<h2><%= loggedInUser.getFirstname() %></h2>



<form method="post" action="<%= request.getContextPath() + "/ReservationServlet" %>">
    <!-- Hidden field for eventId -->
    <input type="hidden" name="eventId" value="<%= event.getEventId() %>" />
    
    <!-- Hidden field for userId -->
    <input type="hidden" name="userId" value="<%= loggedInUser.getUserId() %>" />
    
    <!-- Other fields, like card details -->
    <input type="text" name="cardNumber" placeholder="Enter Card Number" required />
    <br>
    <input type="submit" value="Confirm Reservation" />
</form>
</body>
</html>