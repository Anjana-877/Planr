<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            margin: 0;
            padding: 0;
        }
         .container01 {
    max-width: 400px;
    margin: 20px auto; /* Added 20px top and bottom margin */
    padding: 35px 45px 35px 35px;
    background-color: #fff;
    border-radius: 5px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
}

  h1 {
    text-align: center;
}

label {
    display: block;
    margin-bottom: 10px;
    font-size: 16px; /* Added font size for labels */
}


 label {
            display: block;
            margin-bottom: 10px;
        }

        input[type="text"] {
            width: 90%;
            padding: 10px;
            margin-bottom: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

button {
    width: 95%;
    padding: 10px;
    background-color: blue;
    color: #fff;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 16px; /* Added font size for the button */
}

button:hover {
    background-color: #0056b3;
}
footer {
    min-height: 100px; /* Adjust the height as needed */
}
   .logo img {
        max-width: 100px; /* Adjust the maximum width as needed */
        height: auto; /* This maintains the aspect ratio of the image */
    }
</style>
</head>
<body>


<div class="container01">
<form action="searchrent" method="post">
    <div class="view">
        <label for="firstname">Name:</label>
        <input type="text" id="firstname" name="firstname" required
               title="Please enter a valid Name" 
               placeholder="Enter firstname">
        <div id="validationMessage"></div>
        <button type="submit" class="btn btn-primary btn-block btn-large">Show Booking</button>
    </div>
</form>

</div>
</body>
</html>