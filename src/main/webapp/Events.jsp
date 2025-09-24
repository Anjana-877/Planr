<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.planr.model.Event" %>  
<%@ page import="com.planr.service.EventPageService" %>  
<%@ page import="java.util.ArrayList" %>  
      <%@ page import="com.planr.model.RegisteredUser" %>
<%
	RegisteredUser loggedInUser = (RegisteredUser) session.getAttribute("loggedInUser");
%> 

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Events</title>
    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />
    <!-- Nav Styles -->
    <link
      rel="stylesheet"
      type="text/css"
      href="${pageContext.request.contextPath}/Styles/navStyles.css"
    />
    <!-- Toast -->
    <link
      rel="stylesheet"
      type="text/css"
      href="${pageContext.request.contextPath}/Styles/toast.css"
    />
    
    <!-- Toast -->
    <link
      rel="stylesheet"
      type="text/css"
      href="${pageContext.request.contextPath}/Styles/Events.css"
    />
    
    <!-- Footer -->
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/Styles/footer.css" />
    
  </head>
  <body>
    <header class="header">
        <!-- Navigation bar -->
        <nav class="navbar">
          <!-- Logo -->
          <h2 class="logo"><a href="index.jsp">Planr</a></h2>
          <!-- Navigation Pages -->
          <div class="navTitles">
            <ul>
              <li><a href="Events.jsp">Events</a></li>
              <li><a href="#">Offers</a></li>
              <li><a href="#">Contact</a></li>
              <li>
                <a href="<%= (session.getAttribute("loggedInUser") != null) 
                    ? request.getContextPath() + "/UserProfile/DashBoard.jsp" 
                    : request.getContextPath() + "/Authentication/Login.jsp" %>">
                  <i class="bx bx-user"></i> <!-- Person icon -->
                </a>
              </li>
            </ul>
          </div>
        </nav>
    </header>

    <main class="eventWrapper">
        
        <section class="eventContainer">
            <h1 class="eventTitle">Events</h1>
            <section class="eventCardSection">
            
            
            <%
	
			EventPageService eventPageService = new EventPageService();
			ArrayList<Event> eventPageServiceList = eventPageService.getEvents();
				
				for(Event event: eventPageServiceList) {
					
			%> 
            
            
                <div class="eventItemWrapper">
                    <div class="eventItemContainer">
                        <div class="eventImage">
                            <img src="Assets/EventImages/<%= event.getEventImage() %>.jpeg" alt="">
                        </div>
                        <div class="eventDetails">

                            <div class="eventDetailsSection">
                                <h3 class="eventName"><%= event.getEventName() %></h3>
                                <h4 class="eventLocation"><%= event.getEventLocation() %></h4>
                                <h4 class="eventPrice"><%= event.getEventPrice() %> LKR</h4>
                            </div>
                            
                            
                            <!-- Form -->
                            <div class="addToBookingSection">
                            <form method="post" action="
				                	<%= (session.getAttribute("loggedInUser") != null) 
					              	? request.getContextPath() + "/EventPageServlet" 
					              	: request.getContextPath() + "/Authentication/Login.jsp" %>
				               	" >
				                    <input type="hidden" name="eventId" value="<%= event.getEventId() %>" />
				                    
				                    <button type="submit"  class="bookNowButton"><i class='bx bx-plus' ></i></button>
			                </form>
			                
                            </div>
                        </div>
                    </div>
                </div>
             <%	
			   }
            %>
                
            </section>
        </section>
    </main>
    
    
    <!-- End main -->
    
	    <footer>
	    <div class="footer-container">
	        <div class="footer-logo">
	            <span class="logo-text">Planr</span>
	            <div class="footer-contact">
	                <p class="footer-email">info@planr.com</p>
	                <p class="footer-address">1234 Planr St, Colombo, Sri Lanka</p>
	            </div>
	        </div>
	        <div class="footer-links">
	            <h4>Event Services</h4>
	            <a href="#" class="footer-link">Event Planning</a>
	            <a href="#" class="footer-link">Venue Booking</a>
	            <a href="#" class="footer-link">Catering Services</a>
	            <a href="#" class="footer-link">Entertainment</a>
	        </div>
	        <div class="footer-links">
	            <h4>Resources</h4>
	            <a href="#" class="footer-link">Blog</a>
	            <a href="#" class="footer-link">Help Center</a>
	            <a href="#" class="footer-link">FAQs</a>
	            <a href="#" class="footer-link">Terms & Conditions</a>
	        </div>
	        <div class="footer-links">
	            <h4>Company</h4>
	            <a href="#" class="footer-link">About Us</a>
	            <a href="#" class="footer-link">Careers</a>
	            <a href="#" class="footer-link">Contact Us</a>
	            <a href="#" class="footer-link">Testimonials</a>
	        </div>
	        <div class="footer-socials">
	            <h4>Follow Us</h4>
	            <div class="social-icons">
	                <a href="#" class="social-icon"><i class='bx bxl-facebook'></i></a>
	                <a href="#" class="social-icon"><i class='bx bxl-twitter'></i></a>
	                <a href="#" class="social-icon"><i class='bx bxl-instagram'></i></a>
	                <a href="#" class="social-icon"><i class='bx bxl-linkedin'></i></a>
	            </div>
	        </div>
	    </div>
	    
	</footer>
	<!-- end footer -->
	    
    <!--toast  -->
    <div id="toast" class="toast">
	      <div class="toastContent">
	        <h3 class="toastMessage"></h3>
	        <i class="bx bxs-ghost bx-tada"></i>
	      </div>
    </div>
    
    
        <!-- Toast For Log Out Account (Registered user and Admin-->   
    <%
	    String ReservationSuccessfull = (String) session.getAttribute("ReservationSuccessfull");
	    if (ReservationSuccessfull != null) {
	%>
			<script>
			window.onload = function() {
		          showToast(" <%= ReservationSuccessfull %> ");
		      }
			</script>
	<%
	    session.removeAttribute("ReservationSuccessfull");  // Remove the session attribute after displaying the message
	    }
	%> 	

	<script src="./Scripts/Toast.js"></script>
  </body>
</html>
