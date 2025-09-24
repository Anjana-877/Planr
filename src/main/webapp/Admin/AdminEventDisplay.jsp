<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.planr.model.Admin" %> 
<%
	Admin admin = (Admin) session.getAttribute("admin");
    	if (admin == null) {
        	response.sendRedirect("Authentication/Login.jsp");
    	}
%>



<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Admin Dashboard</title>

    <!-- Icons -->
    <link href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css" rel="stylesheet" />

    <!-- Toast -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/toast.css" />

    <!-- Admin Styles -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/Admin.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/EventDisplay.css" />
  </head>
  <body>
    <main class="container">
      <!-- Sidebar/Menu -->
      <aside class="sidebar">
        <div class="logo">
          <a href="#">Planr</a>
        </div>
        <!-- Admin Details -->
        <div class="AdmindetailsContainer">
          <div class="imageIcon">
            <i class="bx bxs-user-circle"></i>
          </div>
          <div class="adminDetails">
            <h3> <%= admin.getFirstname() %></h3>
            <h4> <%= admin.getEmail() %></h4>
          </div>
        </div>

        <!-- Navigation -->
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

        <!-- Logout -->
        <div class="adminLogout">
          <a href="<%= request.getContextPath() %>/LogOut">
            <i class="bx bx-log-out"></i><h3>Logout</h3>
          </a>
        </div>
      </aside>
      <!-- End Sidebar -->

      <!-- Content Area -->
      <section class="main-content">
        <h1 class="adminMainTitle">Events</h1>
        
        <!-- Events Table -->

        
        <div class="displayEventTableArea">
	        <table>
	          <thead>
	            <tr>
	              <th>Event ID</th>
	              <th>Event Image</th>
	              <th>Event Name</th>
	              <th>Event Location</th>
	              <th>Event Price</th>
	              <th>Action</th>
	            </tr>
	          </thead>
	          <tbody>
	            <c:forEach var="event" items="${allEvents}">
	              <tr>
	                <td>${event.eventId}</td>
	                <td>${event.eventImage}</td>
	                <td>${event.eventName}</td>
	                <td>${event.eventLocation}</td>
	                <td>${event.eventPrice}</td>
	                <td>
	                  <!-- Update Button -->
	                  <%-- <a href="update.jsp?eventId=${event.eventId}&eventImage=${event.eventImage}&eventName=${event.eventName}&eventLocation=${event.eventLocation}&eventPrice=${event.eventPrice}">
	                    <button class="updateEventButton">Update</button>
	                  </a> --%>
	                     <button class="updateEventButton">
						  <a href="<%= request.getContextPath() %>/Admin/AdminUpdateEvent.jsp?eventId=${event.eventId}&eventImage=${event.eventImage}&eventName=${event.eventName}&eventLocation=${event.eventLocation}&eventPrice=${event.eventPrice}">
						    Update
						  </a>
						</button>
	                  
	                  
	                  <!-- Delete Button/Form -->
	                  <form action="${pageContext.request.contextPath}/Admin/DeleteEventServlet" method="post" style="display:inline;">
	                    <input type="hidden" name="eventId" value="${event.eventId}" />
	                    <button class="deleteEventButton">Delete</button>
	                  </form>
	                </td>
	              </tr>
	            </c:forEach>
	          </tbody>
	        </table>
        
        </div>
        
        
      </section>
    </main>
    <!-- End Main Content -->
        <!-- Toast for successful login -->
   <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>



    
    <!-- For update event list -->
    <% if (request.getAttribute("updateEvent") != null) { %>
    <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("updateEvent") %>");
      };
    </script>
    <% } %>
    
     <!-- For delete event list -->
    
    <% if (request.getAttribute("DeleteEvent") != null) { %>
    <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("DeleteEvent") %>");
      };
    </script>
    <% } %>

    <!-- Toast Script -->
    <script src="../Scripts/Toast.js"></script>
  </body>
</html>