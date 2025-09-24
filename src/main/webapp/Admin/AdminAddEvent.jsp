<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.planr.model.Admin" %> 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
 <%
	Admin admin = (Admin) session.getAttribute("admin");
    	if (admin == null) {
        	response.sendRedirect("Authentication/Login.jsp");
    	}
%>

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

    <link rel="stylesheet" href="../Styles/Admin.css" />
    <link rel="stylesheet" href="../Styles/EventInsert.css"/>

</head>
<body>

 <main class="container">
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
        <h1 class="adminMainTitle">Add Event</h1>
        <!-- Add your content here -->


<p>

  <h2 class="addEventTitle">Enter Event Details </h2>
  <br>

  <form class="addEventForm" action ="InsertEventServlet" method ="post">
  <table class="addEventTable">
  <tr>
  <td class="eventFormPlaceholder">Image:</td>
  <td><input type="text" name="eventImage"required></td>
  </tr>
  
  <tr>
  <td class="eventFormPlaceholder" >name:</td>
  <td><input type="text" name="eventName"required></td>
  </tr>
  
  <tr>
  <td class="eventFormPlaceholder">location:</td>
  <td><input type="text" name="eventLocation"required></td>
  </tr>
  
  <tr>
  <td class="eventFormPlaceholder">price:</td>
  <td><input type="text" name="eventPrice"required></td>
  </tr>
  
  <tr>
  <td colspan="2"><input type = "submit"  value= "Submit"></td>
  </tr>
  </table>
  </form>



</p>






      </section>
    </main>
    <!-- End Main -->
    <!-- ********************************************************************************************************************************* -->

    <!-- Toast for Login -->
    <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>
    
    
    <!-- Script for toast/ LogIn Error -->

	<!--For Both Successful Login and Invalid Email or Password.  -->
     <% if (request.getAttribute("AddEventMessage") != null) { %> 
     <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("AddEventMessage") %>");
      };
    </script>
    <% } %>
    
    <script src="../Scripts/Toast.js"></script>
  </body>






</body>
</html>

