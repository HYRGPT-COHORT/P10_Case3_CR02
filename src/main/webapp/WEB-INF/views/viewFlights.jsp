<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Flights - Flight Reservation</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, Helvetica, sans-serif;
	background: #f5f6f8;
	color: #222;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

/* ✅ Dashboard-style Topbar */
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
}

.nav {
	display: flex;
	align-items: center;
	gap: 14px;
}

.user-info {
	color: #cfd6dd;
	font-size: 14px;
	display: flex;
	align-items: center;
	gap: 14px;
}

.back-btn {
	background: #6b7280;
	color: #fff;
	padding: 6px 14px;
	border-radius: 6px;
	text-decoration: none;
	font-size: 13px;
	font-weight: 600;
	transition: background 0.2s;
}

.back-btn:hover {
	background: #4b5563;
}

.logout-btn {
	background: #ef4444;
	color: #fff;
	padding: 6px 14px;
	border-radius: 6px;
	text-decoration: none;
	font-size: 13px;
	font-weight: 600;
	transition: background 0.2s;
}

.logout-btn:hover {
	background: #dc2626;
}

/* Container */
.container {
	max-width: 1400px;
	margin: 40px auto;
	padding: 0 20px;
	flex: 1;
}

.page-header {
	background: white;
	padding: 30px;
	border-radius: 12px 12px 0 0;
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

.page-header h1 {
	font-size: 28px;
	color: #1f2937;
	margin-bottom: 8px;
}

.page-header p {
	color: #6b7280;
	font-size: 15px;
}

/* Tab Styles */
.tabs {
	background: white;
	display: flex;
	border-bottom: 2px solid #e5e7eb;
	box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
}

.tab {
	flex: 1;
	padding: 18px 24px;
	text-align: center;
	font-weight: 600;
	font-size: 16px;
	color: #6b7280;
	background: white;
	transition: all 0.3s;
	position: relative;
	text-decoration: none;
	display: block;
}

.tab:hover {
	background: #f9fafb;
	color: #374151;
}

.tab.active {
	color: #667eea;
	background: white;
}

.tab.active::after {
	content: '';
	position: absolute;
	bottom: -2px;
	left: 0;
	right: 0;
	height: 3px;
	background: #667eea;
}

.tab-badge {
	display: inline-block;
	background: #e5e7eb;
	color: #374151;
	padding: 2px 10px;
	border-radius: 12px;
	font-size: 13px;
	margin-left: 8px;
	font-weight: 700;
}

.tab.active .tab-badge {
	background: #667eea;
	color: white;
}

/* Tab Content */
.tab-content {
	background: #f0f2f5;
	padding: 30px 0;
}

/* Table Styles */
.table-container {
	background: white;
	border-radius: 12px;
	overflow: hidden;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

table {
	width: 100%;
	border-collapse: collapse;
}

thead {
	background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
	color: white;
}

th {
	padding: 16px;
	text-align: left;
	font-weight: 600;
	font-size: 14px;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

tbody tr {
	border-bottom: 1px solid #e5e7eb;
	transition: background 0.2s;
}

tbody tr:hover {
	background: #f9fafb;
}

tbody tr:last-child {
	border-bottom: none;
}

td {
	padding: 16px;
	color: #374151;
	font-size: 15px;
}

.flight-number-cell {
	font-weight: 700;
	color: #667eea;
	font-size: 16px;
}

.time-cell {
	font-weight: 600;
	color: #1f2937;
}

.date-cell {
	font-weight: 600;
	color: #059669;
}

.stat-cell {
	font-weight: 700;
	color: #1f2937;
}

.revenue-cell {
	font-weight: 700;
	color: #059669;
	font-size: 16px;
}

.empty-state {
	text-align: center;
	padding: 80px 20px;
	background: white;
	border-radius: 12px;
	margin: 30px 0;
}

.empty-state-icon {
	font-size: 64px;
	margin-bottom: 20px;
}

.empty-state h3 {
	font-size: 24px;
	color: #1f2937;
	margin-bottom: 10px;
}

.empty-state p {
	color: #6b7280;
}

/* ✅ Dashboard-style Footer */
.footer {
	background: #1f2328;
	color: #cfd6dd;
	padding: 12px 18px;
	font-size: 13px;
	display: flex;
	justify-content: space-between;
	margin-top: auto;
}

@media ( max-width : 1200px) {
	.table-container {
		overflow-x: auto;
	}
	table {
		min-width: 1000px;
	}
}

@media ( max-width : 768px) {
	.user-info {
		font-size: 12px;
	}
	.back-btn, .logout-btn {
		padding: 5px 10px;
		font-size: 12px;
	}
}
</style>
</head>
<body>

	<!-- ✅ Dashboard-style Topbar -->
	<div class="topbar">
		<div class="brand">Flight Reservation</div>
		<div class="nav">
			<div class="user-info">
				<span>${fn:substringBefore(sessionScope.LOGGED_IN_USER.email, '@')}</span>
				<a href="${pageContext.request.contextPath}/admin/dashboard"
					class="back-btn">Dashboard</a> <a
					href="${pageContext.request.contextPath}/auth/logout"
					class="logout-btn">Logout</a>
			</div>
		</div>
	</div>

	<div class="container">
		<div class="page-header">
			<h1>📋 Flight Bookings Overview</h1>
			<p>View upcoming and completed flight journeys with booking
				details</p>
		</div>

		<!-- Tabs -->
		<div class="tabs">
			<a
				href="${pageContext.request.contextPath}/admin/viewflights?tab=upcoming"
				class="tab ${param.tab == 'completed' ? '' : 'active'}"> 🛫
				Upcoming Journeys <span class="tab-badge">${upcomingFlights.size()}</span>
			</a> <a
				href="${pageContext.request.contextPath}/admin/viewflights?tab=completed"
				class="tab ${param.tab == 'completed' ? 'active' : ''}"> ✅
				Completed Journeys <span class="tab-badge">${completedFlights.size()}</span>
			</a>
		</div>

		<!-- Content Based on Tab -->
		<c:choose>
			<c:when test="${param.tab == 'completed'}">
				<!-- Completed Tab Content -->
				<div class="tab-content">
					<c:choose>
						<c:when test="${not empty completedFlights}">
							<div class="table-container">
								<table>
									<thead>
										<tr>
											<th>Flight Number</th>
											<th>Source</th>
											<th>Destination</th>
											<th>Departure Time</th>
											<th>Arrival Time</th>
											<th>Journey Date</th>
											<th>Total Passengers</th>
											<th>Total Bookings</th>
											<th>Total Revenue</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach items="${completedFlights}" var="flight">
											<tr>
												<td class="flight-number-cell">✈️
													${flight.flightNumber}</td>
												<td>${flight.source}</td>
												<td>${flight.destination}</td>
												<td class="time-cell">${flight.departureTime}</td>
												<td class="time-cell">${flight.arrivalTime}</td>
												<td class="date-cell">${flight.journeyDate}</td>
												<td class="stat-cell">${flight.totalSeatsBooked}</td>
												<td class="stat-cell">${flight.totalBookings}</td>
												<td class="revenue-cell">₹${flight.totalRevenue}</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</c:when>
						<c:otherwise>
							<div class="empty-state">
								<div class="empty-state-icon">✅</div>
								<h3>No Completed Journeys</h3>
								<p>There are no completed flight bookings yet</p>
							</div>
						</c:otherwise>
					</c:choose>
				</div>
			</c:when>
			<c:otherwise>
				<!-- Upcoming Tab Content (Default) -->
				<div class="tab-content">
					<c:choose>
						<c:when test="${not empty upcomingFlights}">
							<div class="table-container">
								<table>
									<thead>
										<tr>
											<th>Flight Number</th>
											<th>Source</th>
											<th>Destination</th>
											<th>Departure Time</th>
											<th>Arrival Time</th>
											<th>Journey Date</th>
											<th>Total Passengers</th>
											<th>Total Bookings</th>
											<th>Total Revenue</th>
										</tr>
									</thead>
									<tbody>
										<c:forEach items="${upcomingFlights}" var="flight">
											<tr>
												<td class="flight-number-cell">✈️
													${flight.flightNumber}</td>
												<td>${flight.source}</td>
												<td>${flight.destination}</td>
												<td class="time-cell">${flight.departureTime}</td>
												<td class="time-cell">${flight.arrivalTime}</td>
												<td class="date-cell">${flight.journeyDate}</td>
												<td class="stat-cell">${flight.totalSeatsBooked}</td>
												<td class="stat-cell">${flight.totalBookings}</td>
												<td class="revenue-cell">₹${flight.totalRevenue}</td>
											</tr>
										</c:forEach>
									</tbody>
								</table>
							</div>
						</c:when>
						<c:otherwise>
							<div class="empty-state">
								<div class="empty-state-icon">🛫</div>
								<h3>No Upcoming Journeys</h3>
								<p>There are no flights with upcoming bookings</p>
							</div>
						</c:otherwise>
					</c:choose>
				</div>
			</c:otherwise>
		</c:choose>
	</div>


	<div class="footer">
		<div>Flight Reservation System</div>
		<div>© 2026 Flight Reservation. All rights reserved.</div>
	</div>

</body>
</html>
