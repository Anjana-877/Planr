<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="com.planr.model.Reservation" %>
<%-- <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 1000px;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }

        table, th, td {
            border: 1px solid #ddd;
        }

        th, td {
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #007bff;
            color: #fff;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .no-data {
            text-align: center;
            font-size: 16px;
            color: #666;
            margin-top: 20px;
        }

        .alert {
            background-color: #007bff;
            color: #fff;
            padding: 10px;
            border-radius: 5px;
            text-align: center;
            margin-bottom: 15px;
        }

        @media screen and (max-width: 600px) {
            table, th, td {
                display: block;
                width: 100%;
            }

            th {
                text-align: right;
                padding-right: 10px;
            }

            td {
                text-align: left;
                padding-left: 10px;
                border-top: none;
            }

            tr {
                border: 1px solid #ddd;
                margin-bottom: 10px;
            }
        }
    </style>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/Styles/Admin.css" />
   
</head>
<body>
    <div class="container">
        <h1>Booking Result</h1>
        <c:if test="${not empty message}">
            <div class="alert">
                ${message}
            </div>
        </c:if>

        <c:if test="${not empty reservations}">
            <table>
                <tr>
                    <th>Reservation ID</th>
                    <th>Event ID</th>
                    <th>First Name</th>
                    <th>Event Name</th>
                    <th>Event Location</th>
                    <th>Event Price</th>
                    <th>Reservation Date</th>
                    <th>Status</th>
                </tr>
                <c:forEach var="reservation" items="${reservations}">
                    <tr>
                        <td>${reservation.reservationId}</td>
                        <td>${reservation.eventId}</td>
                        <td>${reservation.firstName}</td>
                        <td>${reservation.eventName}</td>
                        <td>${reservation.eventLocation}</td>
                        <td>${reservation.eventPrice}</td>
                        <td>${reservation.reservationDate}</td>
                        <td>${reservation.status}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>
        
        <c:if test="${empty reservations}">
            <div class="no-data">No reservation data to display.</div>
        </c:if>
    </div>
</body>
</html>
