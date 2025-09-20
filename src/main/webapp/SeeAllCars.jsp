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
    /* Background with gradient */
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        margin: 0;
        padding: 20px;
        color: white;
        position: relative;
    }

    /* Overlay */
    body::before {
        content: "";
        position: fixed;
        inset: 0;
        background: rgba(0, 0, 0, 0.55);
        z-index: -1;
    }

    /* Heading */
    h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 2.8rem;
        letter-spacing: 2px;
        text-transform: uppercase;
        background: linear-gradient(90deg, #00c6ff, #0072ff);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    /* Car grid */
    .car-container {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
        gap: 25px;
        padding: 10px;
    }

    /* Glass effect card */
    .car-card {
        backdrop-filter: blur(15px);
        background: rgba(255, 255, 255, 0.08);
        border-radius: 20px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
        overflow: hidden;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        text-align: center;
        border: 1px solid rgba(255, 255, 255, 0.15);
    }
    .car-card:hover {
        transform: translateY(-10px) scale(1.02);
        box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
    }

    /* Car details */
    .car-details {
        padding: 25px;
    }
    .car-details h3 {
        margin: 10px 0;
        font-size: 1.7rem;
        color: #fff;
    }
    .car-details p {
        font-size: 1rem;
        color: #dcdcdc;
        margin: 8px 0;
    }

    /* Form inputs */
    input[type="datetime-local"] {
        padding: 10px;
        margin: 8px 0;
        width: 95%;
        border: none;
        border-radius: 8px;
        background: rgba(255, 255, 255, 0.15);
        color: white;
        font-size: 0.95rem;
        outline: none;
        transition: all 0.3s ease;
    }
    input[type="datetime-local"]:focus {
        background: rgba(255, 255, 255, 0.25);
        box-shadow: 0 0 10px rgba(0, 114, 255, 0.7);
    }
    input[type="datetime-local"]::-webkit-calendar-picker-indicator {
        filter: invert(1);
    }

    /* 3D Button Styling */
    button {
        padding: 12px;
        width: 100%;
        border: none;
        border-radius: 10px;
        background: linear-gradient(145deg, #0072ff, #00c6ff);
        color: white;
        font-size: 1rem;
        font-weight: bold;
        cursor: pointer;
        transition: all 0.2s ease-in-out;
        box-shadow: 0 5px 0 #005bb5, 0 10px 20px rgba(0,0,0,0.3);
    }
    button:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 0 #004a99, 0 15px 25px rgba(0,0,0,0.4);
    }
    button:active {
        transform: translateY(2px);
        box-shadow: 0 3px 0 #003d7a, 0 5px 15px rgba(0,0,0,0.3);
    }

    /* Floating Go Back Button */
    body > button {
        position: fixed;
        bottom: 20px;
        right: 20px;
        padding: 10px 18px;
        border-radius: 20px;
        background: linear-gradient(145deg, #0072ff, #00c6ff);
        box-shadow: 0 5px 0 #005bb5, 0 12px 25px rgba(0,0,0,0.4);
        font-size: 0.9rem;
        width: auto;
    }
    body > button a {
        color: white;
        text-decoration: none;
    }

    /* See My Bookings - Top Right */
    .section {
        position: fixed;
        top: 20px;
        right: 20px;
        background: rgba(255, 255, 255, 0.08);
        padding: 12px 18px;
        border-radius: 12px;
        backdrop-filter: blur(10px);
        box-shadow: 0 4px 15px rgba(0,0,0,0.4);
        z-index: 1000;
        text-align: center;
    }
    .section h1 {
        font-size: 1rem;
        margin: 0 0 5px;
        color: #fff;
        font-weight: 600;
    }
    .section p {
        font-size: 0.85rem;
        margin: 0 0 10px;
        color: #ccc;
    }
    .see-bookings-btn {
        padding: 8px 14px;
        border-radius: 8px;
        background: linear-gradient(145deg, #0072ff, #00c6ff);
        box-shadow: 0 4px 0 #005bb5, 0 8px 15px rgba(0,0,0,0.4);
        font-weight: bold;
        transition: all 0.3s ease;
    }
    .see-bookings-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 0 #004a99, 0 12px 20px rgba(0,0,0,0.5);
    }
</style>
</head>
<body>

    <!-- See My Bookings - Top Right -->
    <div class="section">
        <h1>Check Your Bookings</h1>
        <p>View all your bookings</p>
        <form action="seemybookings">
            <button type="submit" class="see-bookings-btn">See My Bookings</button>
        </form>
    </div>

    <h2>Available Cars</h2>

    <div class="car-container">
    <%
    List<Car> carList = (List<Car>) request.getAttribute("carList");
    if (carList != null) {
        for (Car c : carList) {
    %>
        <div class="car-card">
            <div class="car-details">
                <h3><%= c.getCarName() %></h3>
                <p>Model: <%= c.getCarModel() %></p>
                <p>Price: ₹<%= c.getCarPricePerHour() %> / hour</p>
                <form action="bookcar" method="post">
                    <input type="hidden" name="carId" value="<%= c.getCarid() %>">
                    Start Date: <input type="datetime-local" name="startDate" required="required"><br>
                    End Date: <input type="datetime-local" name="endDate" required="required"><br>
                    <button type="submit">🚗 Book Now</button>
                </form>
            </div>
        </div>
    <%
        }
    }
    %>
    </div>

    <button><a href="SeeAllCars.html">⬅ Go Back</a></button>

</body>
</html>
