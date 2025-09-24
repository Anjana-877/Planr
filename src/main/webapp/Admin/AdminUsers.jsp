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
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/AdminUsers.css" />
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
        <h1 class="adminMainTitle">Users</h1>
        <!-- Add your content here -->
			
			<section class="allUserTableArea">
				<table class="user-table">
				    <thead>
				        <tr>
				            <th>User ID</th>
				            <th>First Name</th>
				            <th>Last Name</th>
				            <th>Email</th>
				            <th>Actions</th>
				        </tr>
				    </thead>
				    <tbody>
				        <%
				        IUserService iUserService = new UserServiceImpl();
				        ArrayList<RegisteredUser> registeredUsersList = iUserService.getRegisteredUsers();
				
				        for (RegisteredUser registeredUser : registeredUsersList) {
				        %>
				            <tr>
				                <td><%= registeredUser.getUserId() %></td>
				                <td><%= registeredUser.getFirstname() %></td>
				                <td><%= registeredUser.getLastname() %></td>
				                <td><%= registeredUser.getEmail() %></td>
				                <td>
				                    <!-- Form to handle deletion -->
				                    <form method="post" action="AdminDeleteUserServlet" style="display: inline;">
				                        <input type="hidden" name="userId" value="<%= registeredUser.getUserId() %>" />
				                        <button type="submit" class="delete-button" title="Delete User">
				                            <i class="bx bx-trash"></i>
				                        </button>
				                    </form>
				                </td>
				            </tr>
				        <%
				        }
				        %>
				    </tbody>
				</table>
			</section>
    		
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



    
    <!-- For delete user from user list -->
    <% if (request.getAttribute("deleteUserMessage") != null) { %>
    <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("deleteUserMessage") %>");
      };
    </script>
    <% } %>
    
    

    
    

    <script src="../Scripts/Toast.js"></script>
  </body>
</html>
