<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background: #f5f6f8;
	color: #222;
}

.topbar {
	background: #1f2328;
	color: #fff;
	padding: 12px 18px;
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.brand {
	font-weight: 700;
	letter-spacing: .2px;
}

.nav a {
	color: #cfd6dd;
	text-decoration: none;
	margin-left: 14px;
	font-size: 14px;
}

.nav a:hover {
	color: #fff;
}

.wrap {
	max-width: 1000px;
	margin: 26px auto;
	padding: 0 18px;
}

.card {
	background: #fff;
	border: 1px solid #e6e8ec;
	border-radius: 10px;
	padding: 18px;
	box-shadow: 0 1px 2px rgba(0, 0, 0, .04);
}

.card h3 {
	margin: 0 0 14px 0;
	font-size: 18px;
}

.hint {
	font-size: 13px;
	color: #6b7280;
	margin: 6px 0 14px;
}

table {
	width: 100%;
	border-collapse: collapse;
}

thead th {
	text-align: left;
	padding: 10px 8px;
	border-bottom: 1px solid #e6e8ec;
	font-size: 13px;
	color: #374151;
}

tbody td {
	padding: 10px 8px;
	border-bottom: 1px solid #f0f2f5;
	font-size: 14px;
}

.btn {
	display: inline-block;
	padding: 8px 10px;
	border-radius: 8px;
	border: 1px solid transparent;
	cursor: pointer;
	text-decoration: none;
	font-size: 13px;
}

.btn-primary {
	background: #4f46e5;
	color: #fff;
}

.btn-secondary {
	background: #fff;
	color: #111827;
	border-color: #d7dce2;
}

.footer {
	background: #1f2328;
	color: #cfd6dd;
	padding: 12px 18px;
	font-size: 13px;
	display: flex;
	justify-content: space-between;
	margin-top: 285px;
}
</style>
</head>

<body>
	<div class="topbar">
		<div class="brand">Flight Reservation</div>
		<div class="nav">
			<a href="${pageContext.request.contextPath}/home">Home</a> <a
				href="${pageContext.request.contextPath}/auth/login">Login</a> <a
				href="${pageContext.request.contextPath}/auth/signup">Sign Up</a>
		</div>
	</div>

	<div class="wrap">
		<div class="card">
			<h3>Available Flights</h3>
			<p class="hint">
				Route: <b>${source}</b> → <b>${destination}</b>
			</p>

			<c:if test="${empty flights}">
				<p class="hint">No flights found.</p>
				<a class="btn btn-secondary"
					href="${pageContext.request.contextPath}/home">Back</a>
			</c:if>

			<c:if test="${not empty flights}">
				<table>
					<thead>
						<tr>
							<th>Flight</th>
							<th>Route</th>
							<th>Schedule</th>
							<th>Price</th>
							<th>Action</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="f" items="${flights}">
							<tr>
								<td>${f.flightNumber}</td>
								<td>${f.source}→ ${f.destination}</td>
								<td>Dep: ${f.departureTime} | Arr: ${f.arrivalTime}</td>
								<td>${f.pricePerSeat}</td>
								<td>
									<%-- Replace with your booking URL later --%> <a
									class="btn btn-primary"
									href="<c:url value='/booking/new'>
                                    <c:param name='flightId' value='${f.flightId}'/>
                                    </c:url>">Book</a>
								</td>
							</tr>
						</c:forEach>
					</tbody>
				</table>

			</c:if>
		</div>
	</div>

	<div class="footer">
		<div>Flight Reservation System</div>
		<div>© 2026 Flight Reservation. All rights reserved.</div>
	</div>
</body>
</html>