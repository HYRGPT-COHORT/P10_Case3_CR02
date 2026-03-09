<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flight Tickets - Booking #${booking.bookingId}</title>
<style>
body {
	margin: 0;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background: #f0f2f5;
	color: #333;
}

.topbar {
	background: #1f2937;
	color: #fff;
	padding: 16px 24px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

.brand {
	font-weight: 700;
	font-size: 18px;
}

.nav a {
	color: #d1d5db;
	text-decoration: none;
	margin-left: 20px;
	font-size: 14px;
	transition: color 0.2s;
}

.nav a:hover {
	color: #fff;
}

.container {
	max-width: 900px;
	margin: 40px auto;
	padding: 0 20px;
}

.page-title {
	text-align: center;
	margin-bottom: 30px;
}

.page-title h2 {
	margin: 0 0 8px 0;
	font-size: 28px;
	color: #1f2937;
}

.page-title p {
	margin: 0;
	color: #6b7280;
	font-size: 15px;
}

.actions {
	display: flex;
	gap: 12px;
	justify-content: center;
	margin-bottom: 30px;
}

.btn {
	padding: 10px 24px;
	border-radius: 6px;
	font-size: 14px;
	font-weight: 600;
	cursor: pointer;
	border: none;
	text-decoration: none;
	display: inline-block;
	transition: all 0.2s;
}

.btn-back {
	background: #fff;
	color: #374151;
	border: 1px solid #d1d5db;
}

.btn-back:hover {
	background: #f9fafb;
}

.btn-print {
	background: #3b82f6;
	color: #fff;
}

.btn-print:hover {
	background: #2563eb;
}

.ticket {
	background: #fff;
	border-radius: 12px;
	padding: 32px;
	margin-bottom: 24px;
	box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
	border: 1px solid #e5e7eb;
}

.ticket-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-bottom: 20px;
	border-bottom: 2px solid #f3f4f6;
	margin-bottom: 24px;
}

.ticket-title {
	font-size: 18px;
	font-weight: 700;
	color: #1f2937;
}

.passenger-number {
	background: #dbeafe;
	color: #1e40af;
	padding: 6px 12px;
	border-radius: 6px;
	font-size: 13px;
	font-weight: 600;
}

.section {
	margin-bottom: 28px;
}

.section-heading {
	font-size: 13px;
	font-weight: 700;
	text-transform: uppercase;
	color: #6b7280;
	letter-spacing: 0.5px;
	margin-bottom: 12px;
}

.info-row {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
	gap: 20px;
}

.info-field {
	display: flex;
	flex-direction: column;
}

.field-label {
	font-size: 12px;
	color: #6b7280;
	margin-bottom: 4px;
	font-weight: 500;
}

.field-value {
	font-size: 16px;
	color: #1f2937;
	font-weight: 600;
}

.flight-path {
	display: flex;
	align-items: center;
	justify-content: space-between;
	background: #f9fafb;
	padding: 24px;
	border-radius: 8px;
	margin-bottom: 20px;
	border: 1px solid #e5e7eb;
}

.airport {
	text-align: center;
	flex: 1;
}

.airport-code {
	font-size: 28px;
	font-weight: 700;
	color: #1f2937;
	margin-bottom: 4px;
}

.airport-label {
	font-size: 12px;
	color: #6b7280;
	text-transform: uppercase;
}

.arrow {
	font-size: 24px;
	color: #3b82f6;
	margin: 0 20px;
}

.status-badge {
	display: inline-block;
	padding: 6px 12px;
	border-radius: 6px;
	font-size: 12px;
	font-weight: 700;
	text-transform: uppercase;
}

.status-CONFIRMED {
	background: #d1fae5;
	color: #065f46;
}

.status-PENDING {
	background: #fef3c7;
	color: #92400e;
}

.status-CANCELLED {
	background: #fee2e2;
	color: #991b1b;
}

.footer-note {
	text-align: center;
	color: #6b7280;
	font-size: 13px;
	margin-top: 30px;
	padding: 16px;
	background: #f9fafb;
	border-radius: 8px;
	border: 1px solid #e5e7eb;
}

@media print {
	body {
		background: #fff;
	}
	
	.topbar, .actions, .footer-note {
		display: none;
	}
	
	.container {
		margin: 0;
		max-width: 100%;
		padding: 0;
	}
	
	.ticket {
		page-break-inside: avoid;
		page-break-after: always;
		box-shadow: none;
		border: 1px solid #000;
		margin-bottom: 30px;
	}
}

@media (max-width: 768px) {
	.flight-path {
		flex-direction: column;
		gap: 16px;
	}
	
	.arrow {
		transform: rotate(90deg);
		margin: 8px 0;
	}
	
	.info-row {
		grid-template-columns: 1fr;
		gap: 16px;
	}
}
</style>
</head>
<body>

	<div class="topbar">
		<div class="brand">✈️ Flight Reservation</div>
		<div class="nav">
			<a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
			<a href="${pageContext.request.contextPath}/booking/mybookings">My Bookings</a>
			<a href="${pageContext.request.contextPath}/logout">Logout</a>
		</div>
	</div>

	<div class="container">
		<div class="page-title">
			<h2>Flight Tickets</h2>
			<p>Booking #${booking.bookingId} • ${booking.seats} Passenger(s)</p>
		</div>

		<div class="actions">
			<a href="${pageContext.request.contextPath}/booking/mybookings" class="btn btn-back">
				← Back to Bookings
			</a>
			<button onclick="window.print()" class="btn btn-print">
				Print All Tickets
			</button>
		</div>

		<c:forEach items="${passengers}" var="passenger" varStatus="status">
			<div class="ticket">
				<div class="ticket-header">
					<div class="ticket-title">🎫 Boarding Pass</div>
					<div class="passenger-number">Passenger ${status.index + 1} of ${booking.seats}</div>
				</div>

				<!-- Passenger Details -->
				<div class="section">
					<div class="section-heading">Passenger Information</div>
					<div class="info-row">
						<div class="info-field">
							<span class="field-label">Full Name</span>
							<span class="field-value">${passenger.name}</span>
						</div>
						<div class="info-field">
							<span class="field-label">Age</span>
							<span class="field-value">${passenger.age} Years</span>
						</div>
						<div class="info-field">
							<span class="field-label">Gender</span>
							<span class="field-value">${passenger.gender}</span>
						</div>
						<div class="info-field">
							<span class="field-label">Seat Number</span>
							<span class="field-value">${passenger.seatNumber}</span>
						</div>
					</div>
				</div>

				<!-- Flight Route -->
				<div class="section">
					<div class="section-heading">Flight Route</div>
					<div class="flight-path">
						<div class="airport">
							<div class="airport-code">${booking.source}</div>
							<div class="airport-label">Departure</div>
						</div>
						<div class="arrow">→</div>
						<div class="airport">
							<div class="airport-code">${booking.destination}</div>
							<div class="airport-label">Arrival</div>
						</div>
					</div>
				</div>

				<!-- Flight Details -->
				<div class="section">
					<div class="section-heading">Flight Details</div>
					<div class="info-row">
						<div class="info-field">
							<span class="field-label">Flight Number</span>
							<span class="field-value">${booking.flightNumber}</span>
						</div>
						<div class="info-field">
							<span class="field-label">Journey Date</span>
							<span class="field-value">${booking.journeyDate}</span>
						</div>
						<div class="info-field">
							<span class="field-label">Departure Time</span>
							<span class="field-value">${booking.departureTime}</span>
						</div>
						<div class="info-field">
							<span class="field-label">Arrival Time</span>
							<span class="field-value">${booking.arrivalTime}</span>
						</div>
					</div>
				</div>

				<!-- Booking Details -->
				<div class="section">
					<div class="section-heading">Booking Information</div>
					<div class="info-row">
						<div class="info-field">
							<span class="field-label">Booking ID</span>
							<span class="field-value">#${booking.bookingId}</span>
						</div>
						<div class="info-field">
							<span class="field-label">Status</span>
							<span class="status-badge status-${booking.status}">${booking.status}</span>
						</div>
						<div class="info-field">
							<span class="field-label">Booked On</span>
							<span class="field-value">
								<fmt:formatDate value="${booking.bookingDate}" pattern="dd MMM yyyy" />
							</span>
						</div>
						<div class="info-field">
							<span class="field-label">PNR Number</span>
							<span class="field-value">PNR${booking.bookingId}${passenger.passengerId}</span>
						</div>
					</div>
				</div>
			</div>
		</c:forEach>

		<div class="footer-note">
			📌 Please carry a printed or digital copy of this ticket along with a valid photo ID
		</div>
	</div>

</body>
</html>
