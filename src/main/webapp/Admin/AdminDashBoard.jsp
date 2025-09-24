<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.planr.model.Admin" %>
<%@ page import="com.planr.model.RegisteredUser" %>
<%@ page import="com.planr.service.IUserService" %>
<%@ page import="com.planr.service.UserServiceImpl" %>  
<%@ page import="java.util.ArrayList" %>  
<%
	Admin admin = (Admin) session.getAttribute("admin");
    	if (admin == null) {
        	response.sendRedirect("Authentication/Login.jsp");
    	}
%>



<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Admin Dashboard</title>

    <!-- Icons -->
    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />

    <!-- Toast -->
    <link
      rel="stylesheet"
      type="text/css"
      href="${pageContext.request.contextPath}/Styles/toast.css"
    />

    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/Admin.css" /> 
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/AdminDashboard.css" />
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
          <div class="imageIcon"><i class='bx bxs-user-circle ' ></i></div>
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
          <a href="<%= request.getContextPath() %>/LogOut"><i class='bx bx-log-out' ></i><h3>Logout</h3></a>
        </div>
      </aside>
      <!-- End Side Bar -->
<!-- ********************************************************************************************************************************* -->
      <!--Content Area -->
      <section class="main-content">
        <h1 class="adminMainTitle">Dashboard</h1>
        <!-- Add your content here -->
        	
       <%--  <p>Total Registered Users: <%= request.getAttribute("totalUsers") %></p>
    	<p>Total Admins: <%= request.getAttribute("totalAdmins") %></p>
    	<p>Total Events: <%= request.getAttribute("totalEvents") %></p>
    	<p>Total Messages: <%= request.getAttribute("totalMessages") %></p> --%>
    	
    	<div class="dashboard-container">
        <div class="card">
            <img src="./Assets/AdminDashboard/team.png" alt="Icon 1" class="card-icon">
            <h2 class="card-title">Total Registered Users</h2>
            <p class="card-count"><%= request.getAttribute("totalUsers") != null ? request.getAttribute("totalUsers") : 0 %></p>
        </div>
        <div class="card">
            <img src="./Assets/AdminDashboard/admin.png" alt="Icon 2" class="card-icon">
            <h2 class="card-title">Total Admins</h2>
            <p class="card-count"><%= request.getAttribute("totalAdmins") != null ? request.getAttribute("totalAdmins") : 0 %></p>
        </div>
        <div class="card">
            <img src="./Assets/AdminDashboard/events.png" alt="Icon 3" class="card-icon">
            <h2 class="card-title">Total Events</h2>
            <p class="card-count"><%= request.getAttribute("totalEvents") != null ? request.getAttribute("totalEvents") : 0 %></p>
        </div>
        <div class="card">
            <img src="./Assets/AdminDashboard/chat-box.png" alt="Icon 4" class="card-icon">
            <h2 class="card-title">Total Messages</h2>
            <p class="card-count"><%= request.getAttribute("totalMessages") != null ? request.getAttribute("totalMessages") : 0 %></p>
        </div>
         <div class="card">
            <img src="./Assets/AdminDashboard/reservations.png" alt="Icon 2" class="card-icon">
            <h2 class="card-title">Total Reservations</h2>
            <p class="card-count"><%= request.getAttribute("totalReservations") != null ? request.getAttribute("totalReservations") : 0 %></p>
        </div>
    </div>
      </section>
    </main>
    <!-- End Main -->
<!-- ********************************************************************************************************************************* -->


    <!-- Toast for successful login -->
   <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>



    
    		<!-- AdminLoginMessage -->
		<%
		    // Retrieve the AdminLoginMessage from session
		    String AdminLoginMessage = (String) session.getAttribute("AdminLoginMessage");
		    if (AdminLoginMessage != null) {
		%>
		    <script>
		        window.onload = function() {
		            showToast("<%= AdminLoginMessage %>"); 
		        };
		    </script>
		<%
		    // Remove the session attribute so it doesn't persist after displaying
		    session.removeAttribute("AdminLoginMessage");
		    }
		%>

    <script src="./Scripts/Toast.js"></script>
  </body>
</html>
