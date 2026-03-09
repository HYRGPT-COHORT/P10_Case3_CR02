<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard - Flight Reservation</title>
<style>
body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background: #f5f6f8;
	color: #222;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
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

.wrap {
	max-width: 980px;
	margin: 28px auto;
	padding: 0 18px;
	flex: 1;
}

.header {
	margin-bottom: 28px;
}

.header h1 {
	font-size: 28px;
	margin: 0 0 8px 0;
	color: #1f2937;
}

.header p {
	color: #6b7280;
	font-size: 15px;
	margin: 0;
}

.cards {
	display: grid;
	grid-template-columns: 1fr 1fr; 
	gap: 20px;
	margin-top: 24px;
}

.card {
	background: #fff;
	border: 1px solid #e6e8ec;
	border-radius: 10px;
	padding: 24px;
	box-shadow: 0 1px 2px rgba(0, 0, 0, .04);
	text-decoration: none;
	color: inherit;
	display: block;
	transition: all 0.2s;
}

.card:hover {
	box-shadow: 0 4px 12px rgba(0, 0, 0, .08);
	transform: translateY(-2px);
}

.card-icon {
	width: 48px;
	height: 48px;
	border-radius: 10px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 24px;
	margin-bottom: 16px;
}

.card-add .card-icon {
	background: #dcfce7;
	color: #16a34a;
}

.card-view .card-icon {
	background: #dbeafe;
	color: #2563eb;
}

.card h2 {
	font-size: 18px;
	margin: 0 0 8px 0;
	color: #1f2937;
}

.card p {
	color: #6b7280;
	font-size: 14px;
	line-height: 1.5;
	margin: 0;
}

.footer {
	background: #1f2328;
	color: #cfd6dd;
	padding: 12px 18px;
	font-size: 13px;
	display: flex;
	justify-content: space-between;
	margin-top: auto;
}

@media ( max-width : 768px) {
	.cards {
		grid-template-columns: 1fr;
	}
	.user-info {
		font-size: 12px;
	}
	.logout-btn {
		padding: 5px 10px;
		font-size: 12px;
	}
}
</style>
</head>

<body>
	<div class="topbar">
		<div class="brand">Flight Reservation</div>
		<div class="nav">
			<div class="user-info">
				<span>${fn:substringBefore(LOGGED_IN_USER.email, '@')}</span> <a
					href="${pageContext.request.contextPath}/auth/logout"
					class="logout-btn">Logout</a>
			</div>
		</div>
	</div>

	<div class="wrap">
		<div class="header">
			<h1>Admin Dashboard</h1>
			<p>Manage flights and monitor the system</p>
		</div>

		<div class="cards">
			<a href="${pageContext.request.contextPath}/admin/addflight"
				class="card card-add">
				<div class="card-icon">➕</div>
				<h2>Add New Flight</h2>
				<p>Register a new flight route with schedule and pricing details</p>
			</a> <a href="${pageContext.request.contextPath}/admin/viewflights"
				class="card card-view">
				<div class="card-icon">📋</div>
				<h2>View Flights</h2>
				<p>Browse all flights, edit details, or remove flight schedules</p>
			</a>
		</div>
	</div>

	<div class="footer">
		<div>Flight Reservation System</div>
		<div>© 2026 Flight Reservation. All rights reserved.</div>
	</div>
</body>
</html>
