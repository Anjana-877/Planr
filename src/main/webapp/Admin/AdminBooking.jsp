<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.planr.model.Reservation" %>
<%@ page import="com.planr.model.Admin" %>   
 

<%-- <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>


 <%
	Admin admin = (Admin) session.getAttribute("admin");
    	if (admin == null) {
        	response.sendRedirect("Authentication/Login.jsp");
    	}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/Admin.css" />
   
<style>
 
  /* Base table styling */
  
 .reservationTableArea {
 padding: 20px 30px 10px 30px;
 }
.table {
    width: 100%;
    border-collapse: collapse;
    margin: 20px 0;
    font-size: 18px;
    text-align: left;
    font-family: "Montserrat", sans-serif;
 
}

/* Border for table and cells */
.table-bordered th,
.table-bordered td {
    border: 1px solid #ddd;
    padding: 8px;
}

/* Table header styling */
.table-bordered th {
    padding-top: 12px;
    padding-bottom: 12px;
    background-color: #f2f2f2;
    color: #333;
    text-align: center; /* Centering header text */
}

/* Zebra striping for rows */
.table-striped tr:nth-child(even) {
    background-color: #f9f9f9; /* Light gray for even rows */
}

/* Center the content in table cells */
.text-center th,
.text-center td {
    text-align: center;
    font-size:12px;
}
   /* Styling for Update button */
.btn-info {
    background-color: #17a2b8;
    color: white;
    border: none;
    padding: 8px 16px;
    text-decoration: none;
    font-size: 12px;
    cursor: pointer;
    border-radius: 4px;
    margin-right: 5px;
    display: inline-block;
}

.btn-info:hover {
    background-color: #138496;
}

/* Styling for Delete button */
.btn-danger {
    background-color: #dc3545;
    color: white;
    border: none;
    padding: 8px 16px;
    text-decoration: none;
    font-size: 12px;
    cursor: pointer;
    border-radius: 4px;
    display: inline-block;
}

.btn-danger:hover {
    background-color: #c82333;
}

/* Styling for both buttons in the Action column */
.table td form {
    display: inline; /* Keep form inline to align buttons horizontally */
}

.table td {
    vertical-align: middle; /* Align buttons vertically at the center */
}

/* General button styling */
button, a.btn {
    text-align: center;
    transition: background-color 0.3s ease;
}  
</style>

    <!-- Icons -->
    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />
         <!-- Toast -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/toast.css" />
  </head>
  <body>
    <main class="container">
      <!-- Sidebar/Menu -->
      <!-- Sidebar/Menu -->
      <aside class="sidebar">
        <div class="logo">
          <a href="#">Planer</a>
        </div>
        <!-- Admin Details -->
        <div class="AdmindetailsContainer">
          <div class="imageIcon"><i class="bx bxs-user-circle"></i></div>
          <div class="adminDetails">
            <h3> <%= admin.getFirstname() %></h3>
            <h4> <%= admin.getEmail() %></h4>
          </div>
        </div>
        <div class="adminNav">
			<ul>
			    <li><a href="${pageContext.request.contextPath}/AdminDashboardServlet"><i class='bx bxs-dashboard'></i><h3>Dashboard</h3></a></li> 
			    <li><a href="${pageContext.request.contextPath}/Admin/AdminAddEvent.jsp"><i class='bx bx-plus'></i><h3>Add Event</h3></a></li>
			    <li><a href="${pageContext.request.contextPath}/GetEventServlet"><i class='bx bx-calendar'></i><h3>Events</h3></a></li>
			    <li><a href="${pageContext.request.contextPath}/Reservationviewservlet"><i class='bx bx-time'></i><h3>Reservations</h3></a></li>
			    <li><a href="${pageContext.request.contextPath}/Admin/AdminUsers.jsp"><i class='bx bx-user-plus'></i><h3>Users</h3></a></li>
			    <li><a href="${pageContext.request.contextPath}/Admin/AdminChat.jsp"><i class='bx bx-message-square-dots'></i><h3>Chats</h3></a></li>
			</ul>
        </div>
        <div class="adminLogout">
          <a href="<%= request.getContextPath() %>/LogOut"
            ><i class="bx bx-log-out"></i>
            <h3>Logout</h3></a
          >
        </div>
      </aside>
      <!-- End Side Bar -->
      <!-- ********************************************************************************************************************************* -->
      <!--Content Area -->
      <section class="main-content">
        <h1 class="adminMainTitle">Reservations</h1>
        
         <div class="reservationTableArea">
         <table class="table table-bordered table-striped text-center">
				<tr>
					<th colspan="9">All Reservation details</th>
				</tr>
			                <tr>
			                      <th>Reservation ID</th>
						            <th>Event ID</th>
						            <th>First Name</th>
						            <th>Event Name</th>
						            <th>Event Location</th>
						            <th>Event Price</th>
						            <th>Reservation Date</th>
						             <th>Status(0=Reject,1=Accept)</th>
			                    <th>Action</th>
			                </tr>
			
			                <!-- Loop through booking list and display in table -->
			                <c:forEach var="cus" items="${Reservation}">
			                    <tr>
			                        <td>${cus.reservationId}</td>
			                        <td>${cus.eventId}</td>
			                        <td>${cus.firstName}</td>
			                        <td>${cus.eventName}</td>
			                        <td>${cus.eventLocation}</td>
			                        <td>${cus.eventPrice}</td>
			                        <td>${cus.reservationDate}</td>
			                        <td>${cus.status}</td>
			                       
			                        <td>
					                  <!-- Update Button -->
					                  <c:url value="Reservationupdateservlet" var="reservationUpdateUrl">
										    <c:param name="idreservation" value="${cus.reservationId}"/>
										</c:url>
										<a href="${reservationUpdateUrl}" class="btn btn-info">Update</a>
									


 										<!-- Delete Form -->
					                    <c:url value="Reservationdeleteservlet" var="reservationdelete">
					                        <c:param name="reservationId" value="${cus.reservationId}"/>
					                    </c:url>
					                    <form action="${reservationdelete}" method="post" style="display:inline;">
					                        <input type="hidden" name="reservationId" value="${cus.reservationId}">
					                        <button type="submit" class="btn btn-danger">Delete</button>
					                    </form>
					                </td>
			                    </tr>
			                </c:forEach>
			            </table>
         </div>

      </section>
      
      
    </main>
    
    
     
     <!--ReservationUpdated  -->
   	<div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>

    <!-- For update Reservation list -->
    <% if (request.getAttribute("ReservationUpdated") != null) { %>
    <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("ReservationUpdated") %>");
      };
    </script>
    <% } %>
	
	    <!-- For Delete Reservation list -->
    <% if (request.getAttribute("ReservationDeleted") != null) { %>
    <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("ReservationDeleted") %>");
      };
    </script>
    <% } %>
    

    <!-- Toast Script -->
    <script src="./Scripts/Toast.js"></script>
</body>
</html>