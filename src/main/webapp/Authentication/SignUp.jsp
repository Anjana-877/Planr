<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sign Up</title>

    <link
      href="https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css"
      rel="stylesheet"
    />

    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/SignUp.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/toast.css" />
  </head>
  <body>
    <main class="signUpMain">
      <div class="signUpWrapper">
        <!-- X button  -->
        <a href="../index.jsp"><i class="bx bx-x"></i></a>

        <!-- Container -->
        <div class="signUpContainer">
          <div class="topDetails">
            <div class="topLogo">
              <h2 class="logoTitle">Planr</h2>
              <h4>Sign Up</h4>
            </div>

            <div class="signUpFormSection">
              <form action="SignUp" method="post" onsubmit="return validateForm()">
                <div class="nameFields">
                  <div class="firstnameField">
                    <label for="">First Name</label>
                    <input
                      type="text"
                      name="firstname"
                      id="firstname"
                      class="signUpInput"
                      required
                    />
                  </div>
                  <div class="lastnameField">
                    <label for="">Last Name</label>
                    <input
                      type="text"
                      name="lastname"
                      id="lastname"
                      class="signUpInput"
                      required
                    />
                  </div>
                </div>

                <label for="">Address</label>
                <input
                  type="text"
                  name="address"
                  id="address"
                  class="signUpInput"
                  required
                />
                <br />
                <label for="">Phone</label>
                <input
                  type="text"
                  name="phone"
                  id="phone"
                  class="signUpInput"
                  required
                />
                <br />
                <label for="">City</label>
                <input
                  type="text"
                  name="city"
                  id="city"
                  class="signUpInput"
                  required
                />
                <br />
                <label for="">Occupation</label>
                <input
                  type="text"
                  name="occupation"
                  id="occupation"
                  class="signUpInput"
                  required
                />
                <br />
                <label for="">Email</label>
                <input
                  type="text"
                  name="email"
                  id="email"
                  class="signUpInput"
                  required
                />
                <br />

                <div class="passwordFields">
                  <div class="passwordField">
                    <label for="">Password</label>
                    <input
                      type="password"
                      name="password"
                      id="password"
                      class="signUpInput"
                      required
                    />
                  </div>
                  <div class="confirmPasswordField">
                    <label for="">Confirm Password</label>
                    <input
                      type="password"
                      name="confirmPassword"
                      id="confirmPassword"
                      class="signUpInput"
                      value=""
                      required
                    />
                  </div>
                </div>

                <br />
                <input type="submit" class="SignUpButton" value="Sign Up" />
                <br />
              </form>

              <div class="divider"></div>
              <div class="logInSection">
                <p>Already have an account ?</p>
                <a href="Login.jsp">Log In</a>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
    
        <!-- Toast for Delete User Account -->
    <div id="toast" class="toast">
      <div class="toastContent">
        <h3 class="toastMessage"></h3>
        <i class="bx bxs-ghost bx-tada"></i>
      </div>
    </div>
    

    <!-- Validate password -->
  	<script src="../Scripts/ValidatePassword.js"></script>
  	<!-- Toast -->
  	<script src="../Scripts/Toast.js"></script>
  	
  	 

  </body>
</html>
