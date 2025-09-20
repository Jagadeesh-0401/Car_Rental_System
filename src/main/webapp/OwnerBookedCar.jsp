<%@page import="dto.BookCar"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booked Cars</title>
<style>
/* 🌟 Page Styling */
body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: linear-gradient(135deg, #e0eafc, #cfdef3);
	margin: 0;
	padding: 20px;
	color: #2c3e50;
}

h2 {
	text-align: center;
	color: #34495e;
	font-size: 28px;
	margin-bottom: 25px;
}

/* 🌟 Table Container */
.table-container {
	width: 90%;
	margin: auto;
	background: #fff;
	border-radius: 16px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.15);
	overflow: hidden;
	padding: 10px;
}

/* 🌟 Table Styling */
table {
	width: 100%;
	border-collapse: collapse;
}

th, td {
	text-align: center;
	padding: 14px 16px;
	font-size: 15px;
}

th {
	background: #2c3e50;
	color: #fff;
	text-transform: uppercase;
	letter-spacing: 1px;
	font-size: 14px;
}

tr:nth-child(even) {
	background: #f9f9f9;
}

tr:nth-child(odd) {
	background: #ffffff;
}

tr:hover {
	background: #f0f8ff;
	transition: 0.3s ease;
}

/* 🌟 Table Data */
td {
	color: #2c3e50;
	font-weight: 500;
}

/* 🌟 Delete Button */
.delete-btn {
	background: #e74c3c;
	color: #fff;
	padding: 8px 14px;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 14px;
	font-weight: bold;
	transition: all 0.3s ease;
}

.delete-btn:hover {
	background: #c0392b;
	transform: scale(1.05);
}

/* 🌟 Go Back Button */
.go-back {
	position: fixed;
	bottom: 20px;
	right: 20px;
	background: #3498db;
	color: #fff;
	padding: 12px 20px;
	border-radius: 8px;
	cursor: pointer;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
	text-decoration: none;
	font-weight: bold;
	transition: all 0.3s ease;
}

.go-back:hover {
	background: #2980b9;
	transform: scale(1.05);
}

/* 🌟 Empty Message Row */
.empty-msg {
	color: #888;
	font-style: italic;
	font-size: 15px;
	padding: 20px 0;
}
</style>
</head>
<body>
	<h2>🚗 Booked Cars</h2>

	<%
	List<BookCar> carList = (List<BookCar>) request.getAttribute("bookcarlist");
	if (carList != null && !carList.isEmpty()) {
	%>
	<div class="table-container">
		<table>
			<thead>
				<tr>
					<th>Booking Id</th>
					<th>Start Date</th>
					<th>End Date</th>
					<th>Car Id</th>
					<th>Action</th>
				</tr>
			</thead>
			<tbody>
				<%
				for (BookCar c : carList) {
				%>
				<tr>
					<td><%=c.getBookid()%></td>
					<td><%=c.getCar_StartDate()%></td>
					<td><%=c.getCar_EndDate()%></td>
					<td><%=c.getCarid()%></td>
					<td>
						<form action="deleteBookCar" method="post" style="margin: 0;">
							<input type="hidden" name="bookid" value="<%=c.getBookid()%>">
							<input type="hidden" name="carid" value="<%=c.getCarid()%>">
							<button type="submit" class="delete-btn">Delete</button>
						</form>
					</td>
				</tr>
				<%
				}
				} else {
				%>
				<tr>
					<td colspan="5" class="empty-msg">No cars booked yet.</td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
	</div>

	<!-- Fixed bottom-right Go Back button -->
	<a href="OwnerHome.html" class="go-back">⬅ Go Back</a>
</body>
</html>
