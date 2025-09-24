<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.planr.model.Admin" %>   
<%@ page import="com.planr.model.RegisteredUser" %>  
<%@ page import="com.planr.model.Message" %> 
<%@ page import="com.planr.service.MessageService" %>  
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
   
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/ChatAdmin.css" />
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
        <h1 class="adminMainTitle">Chats</h1>
        <!-- Add your content here -->
 
        <div class="messageAreaWrapper">
		    <div class="inboxMessages">
		        <%
		        MessageService messageService = new MessageService();
		        ArrayList<Message> userMessageList = messageService.getUserMessageList();
		
		        for(Message userMessage: userMessageList) {
		        %>  
		        <div class="messageCard">
		            <div class="messageHeader">
		                <div class="userInfo">
		                    <span class="userName">
		                        <%= userMessage.getRegisteredUser().getFirstname() %> <%= userMessage.getRegisteredUser().getLastname() %>
		                    </span>
		                    <span class="userEmail">
		                        <%= userMessage.getRegisteredUser().getEmail() %>
		                    </span>
		                </div>
		                <span class="messageTimestamp">
		                    <%= userMessage.getTimestamp() %>
		                </span>
		            </div>
		            <div class="messageBody">
		                <p><%= userMessage.getUserMessage() %></p>
		            </div>
		            <div class="messageReply">
		                <!-- Form to send a new message -->
		                <form action="${pageContext.request.contextPath}/AdminMessageServlet" method="POST">
		                    <input type="hidden" name="role" value="ADMIN" />
		                    <input type="hidden" name="messageId" value="<%= userMessage.getMessageId() %>" />
		                    <input type="hidden" name="adminId" value="<%= admin.getAdminId() %>" />
		                    <input type="text" name="messageText" class="messageInput" placeholder="Type a message" required />
		                    <button type="submit" class="sendButton">Send</button>
		                </form>
		            </div>
		        </div>
		        <%
		        }
		        %>
		    </div>
		</div>
      </section>
      
    </main>
    <!-- End Main -->
<!-- ********************************************************************************************************************************* -->
	
	    
    <!-- Toast for Delete User Account -->
    <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>
 
 
 
	<!-- Toast for Send Chat Message -->
	
	<%
	    String ChatMessage = (String) session.getAttribute("ChatMessage");
	    if (ChatMessage != null) {
	%>
		    <script>
		      window.onload = function() {
		          showToast(" <%= ChatMessage %> ")
		      };
		    </script>
	<%
	    session.removeAttribute("ChatMessage");  // Remove the session attribute after displaying the message
	    }
	%> 
	
	<script src="../Scripts/Toast.js"></script>
  </body>
</html>
