<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Confirmed</title>
<style>
body {
	font-family: Arial, Helvetica, sans-serif;
	background: #f6f7fb;
	margin: 0
}

.bar {
	background: #111827;
	color: #fff;
	padding: 12px 18px;
	display: flex;
	justify-content: space-between;
	align-items: center
}

.bar a {
	color: #d1d5db;
	text-decoration: none;
	margin-left: 14px;
	font-size: 14px
}

.bar a:hover {
	color: #fff
}

.wrap {
	max-width: 600px;
	margin: 28px auto;
	padding: 0 18px
}

.card {
	background: #fff;
	border: 1px solid #e5e7eb;
	border-radius: 10px;
	padding: 28px;
	text-align: center
}

.success-box {
	background: #d1fae5;
	border: 2px dashed #10b981;
	border-radius: 10px;
	padding: 24px;
	margin: 20px 0
}

.check {
	font-size: 64px;
	color: #10b981;
	margin-bottom: 10px
}

.booking-id {
	font-size: 36px;
	font-weight: 700;
	color: #065f46;
	margin: 10px 0
}

.label {
	font-size: 13px;
	color: #6b7280;
	text-transform: uppercase;
	letter-spacing: 1px;
	font-weight: 700
}

.message {
	color: #374151;
	margin: 20px 0;
	line-height: 1.6
}

.btn {
	display: block;
	width: 100%;
	padding: 12px;
	margin-top: 14px;
	border: 0;
	border-radius: 8px;
	background: #4f46e5;
	color: #fff;
	font-weight: 700;
	text-decoration: none;
	text-align: center;
	cursor: pointer
}

.btn:hover {
	background: #4338ca
}

.btn-secondary {
	background: #fff;
	color: #111827;
	border: 1px solid #d1d5db
}

.btn-secondary:hover {
	background: #f3f4f6
}

.info-box {
	background: #f9fafb;
	border-left: 4px solid #4f46e5;
	padding: 16px;
	margin-top: 24px;
	text-align: left;
	border-radius: 6px
}

.info-box h4 {
	margin: 0 0 10px 0;
	color: #111827;
	font-size: 15px
}

.info-box p {
	margin: 6px 0;
	color: #6b7280;
	font-size: 13px;
	line-height: 1.5
}

@media print {
	.bar, .btn {
		display: none !important
	}
}
</style>
</head>
<body>

	<div class="wrap">
		<div class="card">
			<div class="check">✓</div>
			<h2 style="margin: 0 0 10px 0; color: #111827">Booking Confirmed!</h2>
			<p style="color: #6b7280; margin: 0">Your flight has been successfully booked</p>

			<div class="success-box">
				<div class="label">Your Booking ID</div>
				<div class="booking-id">#${bookingId}</div>
			</div>

			<div class="message">
				<p><b>Congratulations!</b></p>
				<p>Your flight is booked. We've sent confirmation details to your email. 
				Keep your booking ID handy for check-in. Enjoy your flight!</p>
			</div>
			<a href="<c:url value='/dashboard'/>" class="btn">Go to Dashboard</a>
			<button onclick="window.print()" class="btn btn-secondary">Print Confirmation</button>

			<div class="info-box">
				<h4>Important Travel Information</h4>
				<p><b>Check-in:</b> Arrive at least 2 hours before departure.</p>
				<p><b>ID Required:</b> Carry a valid government-issued photo ID.</p>
				<p><b>Support:</b> Call 1-800-FLY-DELO for assistance.</p>
			</div>
		</div>
	</div>

</body>
</html>