<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.planr.model.RegisteredUser" %> 
<%
	RegisteredUser loggedInUser = (RegisteredUser)
		session.getAttribute("loggedInUser"); 

	if (loggedInUser == null) {
		response.sendRedirect("Authentication/Login.jsp"); 
	} 
%>

<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Deactivate</title>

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
      href="${pageContext.request.contextPath}/Styles/Deactivate.css"
    />
    
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/Styles/DeleteAccountModel.css"
    />

    
  </head>
  <body>
    <main class="container">
      <!-- Sidebar/Menu -->
      <aside class="sidebar">
        <div class="logo">
          <a href="../index.jsp">Planr</a>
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
        <h1 class="userMainTitle">Deactivate</h1>
        <!-- Add your content here -->
         <div class="DeactivateWarningWrapper">
         
         
            <div class="DeactivateWarningContainer">
                <h3>Deactivating this account will result in the permanent removal of the user and all related data from the system. This is a final action that cannot be undone. Please review the following points before proceeding.</h3>
                <ul>
                   <li>1. The user account will be permanently deleted.</li>
                    <li>2. All associated data will be irreversibly removed.</li>
                    <li>3. This action cannot be undone.</li>
                    <li>4. Ensure you have reviewed all details thoroughly before proceeding.</li>                     
                </ul>
            </div>
           
           <!-- DeactivateButton -->
            <div class="deactivateSection">
                <button id="openDeleteModalButton" class="delete-button">Deactivate Account</button>
			</div>
           
           
          </div>
            

           
        </section>
 
    </main><!-- End Main -->
    
        <!-- Toast for Delete User Account -->
    <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>
    
    
    
    <!-- Delete Model -->

	<div id="deleteModal">
	    <div class="modal-content">
	        <span class="closeDeleteModelButton" id="closeDeleteModelButton"><i class="bx bx-x"></i></span>
	        <h2>Confirm Account Deactivation</h2>
	        <p>Please enter your password to confirm deletion.</p>
	        <form id="deleteForm" action="DeleteUserServlet" method="post">
	            <input type="hidden" name="registeredUserIDForDeleteAcc" value="<%= loggedInUser.getUserId() %>">
	            <input type="password" name="passwordForDeleteAcc" placeholder="Enter password" required />
	            <button type="submit" class="delete-button">Confirm Delete</button>
	        </form>
	    </div>
	</div>
    
    <!-- ********************************************************************************************************************************* -->
	
	<!-- Invalid Password for delete account Toast -->
	<% if (request.getAttribute("deleteUserInfo") != null) { %>
    <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("deleteUserInfo") %>");
      };
    </script>
    <% } %>

    <script src="../Scripts/Toast.js"></script>
    <script src="../Scripts/DeactivateModel.js"></script>
  </body>
</html>
