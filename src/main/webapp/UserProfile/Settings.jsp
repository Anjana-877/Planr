 <%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> 
<%@ page import="com.planr.model.RegisteredUser" %> 
<%
	RegisteredUser loggedInUser = (RegisteredUser)
		session.getAttribute("loggedInUser"); if (loggedInUser == null) {
		response.sendRedirect("Authentication/Login.jsp"); 
	} 
%> 

<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Settings</title>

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
    
    <!-- UserSettings -->
    <link
      rel="stylesheet"
      href="${pageContext.request.contextPath}/Styles/UserSettings.css"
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
        <h1 class="userMainTitle">Settings</h1>
        <!-- Add your content here -->
        <section class="settingsFormContainer">
          <form
            action="UpdateUserServlet"
            class="updateUserAccount"
            method="post"
            onsubmit="return validateUpdateForm()"
          >
            <!-- form for update user -->

            <!-- to get registeredUser ID -->
            <input
              type="hidden"
              name="registeredUserID"
              id="registeredUserID"
              value="<%=loggedInUser.getUserId()%>"
              required
            />
            <h1 class="updateAccount">Update Account</h1>

            <label for="">First Name</label>
            <input
              type="text"
              name="firstname"
              id="firstname"
              value="<%= loggedInUser.getFirstname() %>"
              class="settingsInput"
              required
            />
            <br />
            <label for="">Last Name</label>
            <input
              type="text"
              name="lastname"
              id="lastname"
              value="<%= loggedInUser.getLastname() %>"
              class="settingsInput"
              required
            />
            <br />
            <label for="">Address</label>
            <input
              type="text"
              name="address"
              id="address"
              value="<%= loggedInUser.getAddress() %>"
              class="settingsInput"
              required
            />
            <br />
            <label for="">Phone</label>
            <input
              type="text"
              name="phone"
              id="phone"
              value="<%= loggedInUser.getPhone() %>"
              class="settingsInput"
              required
            />
            <br />
            <label for="">City</label>
            <input
              type="text"
              name="city"
              id="gender"
              value="<%= loggedInUser.getCity() %>"
              class="settingsInput"
              required
            />
            <br />
            <label for="">Occupation</label>
            <input
              type="text"
              name="occupation"
              id="email"
              value="<%= loggedInUser.getOccupation() %>"
              class="settingsInput"
              required
            />
            <br />
            <label for="">Email</label>
            <input
              type="email"
              name="email"
              id="email"
              value="<%= loggedInUser.getEmail() %>"
              class="settingsInput"
              required
            />
            <div class="divider"></div>
            <h1 class="updatePassword">Change Password</h1>
            <br />
            <label for="">New Password</label>
            <input
              type="password"
              name="newPassword"
              id="newPassword"
              class="settingsInput"
            />
            <br />
            <label for="">Confirm New Password</label>
            <input
              type="password"
              name="confirmNewPassword"
              id="confirmNewPassword"
              value=""
              class="settingsInput"
            />
            <br />
            <input
              type="submit"
              value="Update My Details"
              class="updateAccountButton"
            />
            <br />
          </form>
          <!-- End of the Updating form-->
        </section>
      </section>
    </main>
    <!-- End Main -->
    <!-- ********************************************************************************************************************************* -->

    <!-- Toast for Update Account -->
    <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>

    <!-- Update Account Toast  -->
    <% if (request.getAttribute("UpdateAccount") != null) { %>
    <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("UpdateAccount") %>");
      };
    </script>
    <% } %>
    
     <!-- Validate password -->
  	<script src="../Scripts/ValidatePassword.js"></script>

    <script src="../Scripts/Toast.js"></script>
  </body>
</html>
