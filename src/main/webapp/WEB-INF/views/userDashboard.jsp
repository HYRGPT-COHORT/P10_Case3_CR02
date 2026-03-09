<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>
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

.welcome {
	background: #fff;
	border: 1px solid #e6e8ec;
	border-radius: 10px;
	padding: 20px;
	margin-bottom: 20px;
	box-shadow: 0 1px 2px rgba(0, 0, 0, .04);
}

.welcome h2 {
	margin: 0 0 8px 0;
	color: #111827;
}

.welcome p {
	margin: 0;
	color: #6b7280;
	font-size: 14px;
}

.grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 18px;
}

.card {
	background: #fff;
	border: 1px solid #e6e8ec;
	border-radius: 10px;
	padding: 24px;
	box-shadow: 0 1px 2px rgba(0, 0, 0, .04);
	text-align: center;
	transition: all 0.3s;
	cursor: pointer;
	text-decoration: none;
	display: block;
	color: inherit;
}

.card:hover {
	transform: translateY(-4px);
	box-shadow: 0 8px 16px rgba(0, 0, 0, .1);
	border-color: #4f46e5;
}

.icon {
	font-size: 48px;
	margin-bottom: 12px;
}

.card h3 {
	margin: 0 0 8px 0;
	font-size: 18px;
	color: #111827;
}

.card p {
	margin: 0;
	color: #6b7280;
	font-size: 13px;
}

.footer {
	background: #1f2328;
	color: #cfd6dd;
	padding: 12px 18px;
	font-size: 13px;
	display: flex;
	justify-content: space-between;
	margin-top: 225px;
}

@media ( max-width : 820px) {
	.grid {
		grid-template-columns: 1fr;
	}
}
</style>
</head>
<body>

	<div class="topbar">
		<div class="brand">Flight Reservation</div>
		<div class="nav">
		<a href="${pageContext.request.contextPath}/auth/logout">Logout</a>
		</div>
	</div>

	<div class="wrap">
		<div class="welcome">
			 <h2>Welcome, ${fn:substringBefore(LOGGED_IN_USER.email, '@')}!</h2>
			
		</div>

		<div class="grid">
			<a href="${pageContext.request.contextPath}/booking/mybookings" class="card">
				<div class="icon">📋</div>
				<h3>My Bookings</h3>
				<p>View and manage your flight bookings</p>
			</a> 
			<a href="${pageContext.request.contextPath}/home" class="card">
				<div class="icon">✈️</div>
				<h3>Search Flights</h3>
				<p>Find and book new flights</p>
			</a>
		</div>
	</div>

	<div class="footer">
		<div>Flight Reservation System</div>
		<div>© 2026 Flight Reservation. All rights reserved.</div>
	</div>

</body>
</html>
