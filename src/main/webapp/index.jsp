<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.planr.model.RegisteredUser" %>
<%
	RegisteredUser loggedInUser = (RegisteredUser) session.getAttribute("loggedInUser");
%>

    
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Planr</title>
	
	<!-- Icons -->
    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />
    <!-- Nav Styles -->
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/Styles/navStyles.css" />
    <!-- Home Page Styles -->
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/Styles/index.css" />
  	 
  	 <!-- Toast -->
  	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/Styles/toast.css" />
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

    <main>
      <!-- Hero -->
      <section class="hero">
        <!-- left -->
        <div class="heroLeft">
          <div class="heroLeftContent">
            <div class="description">
              <h1 class="heroTitle">
                Plan Your <br />
                Dream <br />
                Event Now
              </h1>
              <h4 class="heroSubtitle">
                Create unforgettable moments with ease and style.
                <br />Experience seamless planning with our expert team. <br />
                Make your vision a reality.
              </h4>
              <button class="bookNow">Book Now</button>
            </div>
          </div>
        </div>
        <!-- Right -->
        <div class="heroRight">
          <div class="heroImageContainer">
            <div class="heroImage"></div>
            <div class="heroImage"></div>
            <div class="heroImage"></div>
          </div>
        </div>
      </section>
      <!-- Summary Block -->
      <section class="summary">
        <div class="summaryContentWrapper">
          <div class="summaryContent">
            <h2>Wedding</h2>
            <h4>Celebrate Love Perfectly</h4>
          </div>
          <div class="vLine"></div>
          <div class="summaryContent">
            <h2>Meeting</h2>
            <h4>Connect with Purpose</h4>
          </div>
          <div class="vLine"></div>
          <div class="summaryContent">
            <h2>Party</h2>
            <h4>Let the Fun Begin</h4>
          </div>
          <div class="vLine"></div>
          <div class="summaryContent">
            <h2>Function</h2>
            <h4>Host with Elegance</h4>
          </div>
        </div>
      </section>

      <!-- About Description -->
      <section class="intro">
        <div class="introWrapper">
          <h1 class="introTitle">What we offer</h1>
          <h3 class="introContent">
            We deliver comprehensive event management, handling every aspect
            from planning to execution. Our services include venue selection,
            décor design, entertainment coordination, and guest management. We
            prioritize your vision, offering flexible packages that adapt to
            your needs. With our cutting-edge tools and industry expertise, we
            streamline the planning process, ensuring a seamless and stress-free
            experience.
          </h3>
        </div>
      </section>

      <!-- Banner -->
      <section class="banner">
        <div class="bannerWrapper">
          <!-- Image -->
          <div class="bannerLeft"></div>
          <div class="bannerRight">
            <div class="bannerContent">
              <h1 class="bannerTitle">Why should you choose us ?</h1>
              <p>
                We specialize in delivering exceptional events with unmatched
                attention to detail. Our team ensures every aspect is flawlessly
                executed, creating memorable experiences. Trust our expertise to
                bring your vision to life with creativity and precision.
              </p>
            </div>
          </div>
        </div>
      </section>

      <!-- Gallary  -->
      <section class="gallary">
        <div class="gallaryWrapper">
          <h1 class="gallaryTitle">Gallary</h1>
          <h3 class="gallaryContent">
            At Planr, we specialize in creating unforgettable events tailored to your unique vision. 
	        Our gallery showcases a selection of our meticulously executed events, highlighting our 
	        attention to detail, creativity, and dedication to excellence. Whether it's a corporate 
	        gathering, a wedding, or a private celebration, we handle every aspect, ensuring a 
	        seamless experience that reflects your style. Explore our photos to see the moments we've 
	        crafted for our clients.
          </h3>
          
		          <div class="gallaryItemsWrapper">
		            <div class="gallaryItemContainer">
		              <div class="gallaryItemCard">
		                <img src="Assets/Gallary/gallary3.jpg" alt="" />
		              </div>
		              <div class="gallaryItemCard">
		                <img src="Assets/Gallary/gallary7.jpg" alt="" />
		              </div>
		              <div class="gallaryItemCard">
		                <img src="Assets/Gallary/gallary1.jpg" alt="" />
		              </div>
		              <div class="gallaryItemCard">
		                <img src="Assets/Gallary/gallary4.jpg" alt="" />
		              </div>
		              <div class="gallaryItemCard">
		                <img src="Assets/Gallary/gallary5.jpg" alt="" />
		              </div>
		              <div class="gallaryItemCard">
		                <img src="Assets/Gallary/gallary6.jpg" alt="" />
		              </div>
		            </div>
		          </div>
	          
	        </div>
      </section>
      
      <!-- Services -->
      <section class="services">
        <div class="servicesWrapper">
          <h1 class="servicesTitle">Services</h1>
          <div class="serviceContainer">
            <div class="serviceItemWrapper">
              <div class="serviceItem">
                <i class="bx bx-camera"></i>
                <h4>Photo</h4>
              </div>
              <div class="serviceItem">
                <i class="bx bx-speaker"></i>
                <h4>Sound</h4>
              </div>
              <div class="serviceItem">
                <i class="bx bx-bowl-hot"></i>
                <h4>Food</h4>
              </div>
              <div class="serviceItem">
                <i class="bx bxs-drink"></i>
                <h4>Beverage</h4>
              </div>
              <div class="serviceItem">
                <i class="bx bxs-car"></i>
                <h4>Parking</h4>
              </div>
            </div>
          </div>
        </div>
      </section>

    </main>
    
    <!-- Footer -->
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
    
    
     <!------------------------------------------------------------------------------------------------------>
    
    <!-- Toast for Delete User Account -->
    <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>
 
    
    <!------------------------------------------------------------------------------------------------------>
    
    <!-- Toast For Log Out Account (Registered user and Admin-->   
    <%
	    String loginOut = (String) session.getAttribute("loginOut");
	    if (loginOut != null) {
	%>
			<script>
			window.onload = function() {
		          showToast(" <%= loginOut %> ");
		      }
			</script>
	<%
	    session.removeAttribute("loginOut");  // Remove the session attribute after displaying the message
	    }
	%> 	
    
    
    
    <!-- Toast For delete Account -->
	<%
	    String deleteUserInfo = (String) session.getAttribute("deleteUserInfo");
	    if (deleteUserInfo != null) {
	%>
		    <script>
		      window.onload = function() {
		          showToast("<%= deleteUserInfo %> ")
		      };
		    </script>
	<%
	    session.removeAttribute("deleteUserInfo");  // Remove the session attribute after displaying the message
	    }
	%> 
	
	<script src="./Scripts/Toast.js"></script>

  </body>


</html>
