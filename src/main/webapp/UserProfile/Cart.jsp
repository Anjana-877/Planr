<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> <%@ page import="com.planr.model.RegisteredUser" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %> 

<%

	RegisteredUser loggedInUser = (RegisteredUser) session.getAttribute("loggedInUser"); 

	if (loggedInUser == null) {
	response.sendRedirect("Authentication/Login.jsp"); 
	} 

%> 

<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Cart</title>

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

    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/Styles/User.css"
    />
    
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/Styles/UserCart.css"
    />

    <link rel="stylesheet" href="Styles/User.css" />
  </head>
  <body>
    <main class="container">
      <!-- Sidebar/Menu -->
      <aside class="sidebar">
        <div class="logo">
          <a href="./index.jsp">Planr</a>
        </div>
        <!-- User Details -->
        <div class="UserdetailsContainer">
          <div class="imageIcon"><i class="bx bxs-user-circle"></i></div>
          <div class="userDetails">
            <h3><%= loggedInUser.getFirstname() %></h3>
            <h4><%= loggedInUser.getEmail() %></h4>
          </div>
        </div>
        <div class="userNav">
          <ul>
            <li>
              <a
                href="<%= request.getContextPath() %>/UserProfile/DashBoard.jsp"
                ><i class="bx bxs-dashboard"></i>
                <h3>Dashboard</h3></a
              >
            </li>
            <li>
              <a href="<%= request.getContextPath() %>/UserProfile/Settings.jsp"
                ><i class="bx bx-bar-chart-alt-2"></i>
                <h3>Settings</h3></a
              >
            </li>
            <li>
              <a href="../ReservationCart?userId=${loggedInUser.getUserId()}"
                ><i class="bx bx-plus"></i>
                <h3>Cart</h3></a
              >
            </li>
            <li>
              <a
                href="<%= request.getContextPath() %>/UserProfile/Deactivate.jsp"
                ><i class="bx bx-shield-x"></i>
                <h3>Deactivate</h3></a
              >
            </li>
            <li>
              <a
                href="<%= request.getContextPath() %>/UserProfile/UserChat.jsp"
                ><i class='bx bx-message-square-dots'></i></i>
                <h3>Chats</h3></a
              >
            </li>
          </ul>
        </div>
        <div class="userLogout">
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
        <h1 class="userMainTitle">Cart</h1>
        <!-- Add your content here -->
		     <div class="table-container">
				    <h2>Reservation Details</h2>
				    <table>
				        <thead>
				            <tr>
				                <th>Event Name</th>
				                <th>Location</th>
				                <th>Date</th>
				                <th>Status</th>
				            </tr>
				        </thead>
				        <tbody>
				            <c:forEach var="reservation" items="${reservations}">
				                <tr>
				                    <td>${reservation.eventName}</td>
				                    <td>${reservation.eventLocation}</td>
				                    <td>${reservation.reservationDate}</td>
				                    <td>
				                        <c:choose>
				                            <c:when test="${reservation.status == 1}">
				                                <span class="status approved">Approved</span>
				                            </c:when>
				                            <c:otherwise>
				                                <span class="status pending">Pending</span>
				                            </c:otherwise>
				                        </c:choose>
				                    </td>
				                </tr>
				            </c:forEach>
				        </tbody>
				    </table>
				</div>
      </section>
    </main>
    <!-- End Main -->
    <!-- ********************************************************************************************************************************* -->

    <script src="../Scripts/Toast.js"></script>
  </body>
</html>
