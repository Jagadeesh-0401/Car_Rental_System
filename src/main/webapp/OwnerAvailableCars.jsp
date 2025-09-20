<%@page import="dto.Car"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Available Cars for Booking</title>
<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #4facfe, #00f2fe);
        margin: 0;
        padding: 20px;
        color: #333;
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 28px;
        color: #fff;
        text-shadow: 1px 1px 3px rgba(0,0,0,0.3);
    }

    .car-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 25px;
        max-width: 1200px;
        margin: 0 auto;
    }

    .car-card {
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        padding: 20px;
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .car-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 12px 25px rgba(0,0,0,0.25);
    }

    .car-details h3 {
        margin: 0;
        color: #0072ff;
        font-size: 22px;
    }

    .car-details p {
        margin: 8px 0;
        font-size: 15px;
        color: #444;
    }

    /* Go Back Button fixed at bottom-right */
    .go-back {
        position: fixed;
        bottom: 20px;
        right: 20px;
        padding: 12px 25px;
        background: linear-gradient(135deg, #ff512f, #dd2476);
        border: none;
        border-radius: 10px;
        font-size: 16px;
        cursor: pointer;
        text-align: center;
        transition: 0.3s;
        box-shadow: 0 6px 15px rgba(0,0,0,0.2);
    }

    .go-back a {
        color: white;
        text-decoration: none;
        font-weight: bold;
    }

    .go-back:hover {
        background: linear-gradient(135deg, #dd2476, #ff512f);
        transform: scale(1.05);
    }
</style>
</head>
<body>

    <h2>🚗 Available Cars</h2>

    <div class="car-container">
    <%
    List<Car> carList = (List<Car>) request.getAttribute("carList");
    if (carList != null) {
        for (Car c : carList) {
    %>
        <div class="car-card">
            <div class="car-details">
                <h3><%= c.getCarName() %></h3>
                <p><b>Model:</b> <%= c.getCarModel() %></p>
                <p><b>Price:</b> ₹<%= c.getCarPricePerHour() %> / hour</p>
                <p><b>CarNo:</b> <%= c.getCarNo() %> </p>
                <p> <b>OwnerName:</b> <%= c.getOwnerName() %> </p>
                
            </div>
        </div>
    <%
        }
    }
    %>
    </div>

    <!-- Fixed bottom-right Go Back button -->
    <button class="go-back"><a href="OwnerHome.html">⬅ Go Back</a></button>

</body>
</html>
