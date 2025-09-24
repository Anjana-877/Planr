<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Event</title>

 <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/EventUpdate.css" />

</head>
<body>
		<h1 class="updateEventTitle">Update Event</h1>
		
		<%
		
		
		String eventId= request.getParameter("eventId");
		String eventImage = request.getParameter("eventImage");
		String eventName = request.getParameter("eventName");
		String eventLocation = request.getParameter("eventLocation");
		String eventPrice = request.getParameter("eventPrice");
		
		
		
		%>
		
		
		<form action = "UpdateEventServlet" method = "post">
			<table>
			
			<tr>
			<td>ID:</td>
			<td><input type="text" name="eventId" value="<%=eventId%>"readonly></td>
			</tr>
			
			<tr>
			<td>Image:</td>
			<td><input type="text" name="eventImage" value="<%=eventImage%>"required></td>
			</tr>
			
			<tr>
			<td>name:</td>
			<td><input type="text" name="eventName" value="<%=eventName%>"required></td>
			</tr>
			
			<tr>
			<td>location:</td>
			<td><input type="text" name="eventLocation" value="<%=eventLocation%>"required></td>
			</tr>
			
			<tr>
			<td>price:</td>
			<td><input type="text" name="eventPrice" value="<%=eventPrice%>"required></td>
			</tr>
			
			<tr>
			<td colspan="2"><input type = "submit"  value= "Submit"></td>
			</tr>
			</table>
		</form>



</body>
</html>