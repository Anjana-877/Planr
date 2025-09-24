<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%> 
<%@ page import="com.planr.model.RegisteredUser" %> 
<%@ page import="com.planr.model.Admin" %> 
<%@ page import="com.planr.model.Admin" %> 
<%@ page import="com.planr.model.Message" %>  
<%@ page import="java.util.ArrayList" %> 
<%@ page import="com.planr.service.MessageService" %> 


<%
	RegisteredUser loggedInUser = (RegisteredUser) session.getAttribute("loggedInUser"); 
	Admin admin = (Admin) session.getAttribute("admin"); 

	

	if (loggedInUser == null) {
	response.sendRedirect("Authentication/Login.jsp"); 
	
	} 
%> 

<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Dashboard</title>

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
      href="${pageContext.request.contextPath}/Styles/ChatUser.css"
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
                ><i class='bx bx-message-square-dots'></i>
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
        <h1 class="userMainTitle">Chats</h1>
        <!-- Add your content here -->
        <div class="messageAreaWrapper">
          
				<%
				    int loggedInUserId = loggedInUser.getUserId();
				    MessageService messageService = new MessageService();
				    ArrayList<Message> userMessageList = messageService.getUserInbox(loggedInUserId);
				
				    for (Message message : userMessageList) {
				%>
				    <div class="messageWrapper">
				        <p class="messageTimestamp"><%= message.getTimestamp() %></p>
				        
				        <% if (message.getUserMessage() != null && !message.getUserMessage().isEmpty()) { %>
				            <!-- User Message (aligns to the right) -->
				            <div class="userMessage">
				                <p><%= message.getUserMessage() %></p>
				            </div>
				        <% } %>
				        
				        <% if (message.getAdminMessage() != null && !message.getAdminMessage().isEmpty()) { %>
				            <!-- Admin Message (aligns to the left) -->
				            <div class="adminMessage">
				                <p><%= message.getAdminMessage() %></p>
				            </div>
				        <% } %>
				    </div>
				<%
				    }
				%>
        </div>
      </section>
      
      <div class="sendMessageForm">
        <!-- Form to send a new message -->
        <form class="sendMessageFormArea" action="${pageContext.request.contextPath}/UserMessageServlet" method="POST">
        	<input type="hidden" name="role" value="REGISTEREDUSER" />
          	<input type="hidden" name="userId" value="<%= loggedInUser.getUserId() %>" />
          	<input type="hidden" name="adminId" value="<%= admin == null ? 1 : admin.getAdminId() %>" /><!-- Set Default admin Id -->
          	<input
            type="text"
            name="messageText"
            placeholder="Type a message"
            class="messageFieldInput"
            required
          	/>
          <button class="userMessageSendButton" type="submit"><i class='bx bxs-send'></i></button>
        </form>
      </div>
    </main>
    <!-- End Main -->
    <!-- ********************************************************************************************************************************* -->
  </body>
</html>
