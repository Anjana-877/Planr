<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Log In</title>

    <!-- Icons -->
    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />

	<!-- Login CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/Login.css" />
    
     <!-- Toast -->
  	<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/Styles/toast.css" />
  	 
  </head>
  <body>
    <main class="loginMain">
      <div class="loginWrapper">
        <!-- X button  -->
        <a href="../index.jsp"><i class="bx bx-x"></i></a>

        <!-- Container -->
        <div class="loginContainer">
          <div class="topDetails">
            <div class="topLogo">
              <h2 class="logoTitle">Planr</h2>
              <h4>Log In</h4>
            </div>

            <div class="loginFormSection">
              <form action="LogIn" method="post">
                <label for="">Email</label> <br />
                <input
                  type="email"
                  name="email"
                  id="userEmail"
                  class="logInInput"
                  required
                />
                <br />
                <label for="">Password</label> <br />
                <input
                  type="password"
                  name="password"
                  id="userPassword"
                  class="logInInput"
                  required
                />
                <br />
                <input class="loginButton" type="submit" value="Log In" />
                <br />
              </form>
              <div class="divider"></div>
              <div class="signUpSection">
                <p>Do not have an account ?</p>
                <a href="SignUp.jsp">Sign Up</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
    <!-- end of code -->
    

 	<!-- Toast for Login -->
    <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>
    
    
    <!-- Script for toast/ LogIn Error -->

	<!--For Both Successful Login and Invalid Email or Password.  -->
     <% if (request.getAttribute("loginMessage") != null) { %> 
     <script>
      window.onload = function() {
          showToast("<%= request.getAttribute("loginMessage") %>");
      };
    </script>
    <% } %>
    
    <script src="../Scripts/Toast.js"></script>

	
  </body>
</html>
