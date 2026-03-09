
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flight Reservation</title>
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

.grid {
	display: grid;
	gap: 18px;
}

.grid-two {
	grid-template-columns: 1fr 1fr;
}

.grid-one {
	grid-template-columns: 1fr;
	max-width: 500px;
	margin: 0 auto;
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

.label {
	display: block;
	font-size: 13px;
	color: #4b5563;
	margin: 10px 0 6px;
}

.input {
	width: 80%;
	padding: 10px 12px;
	border: 1px solid #d7dce2;
	border-radius: 8px;
	outline: none;
}

.input:focus {
	border-color: #7aa7ff;
	box-shadow: 0 0 0 3px rgba(122, 167, 255, .25);
}

.btn {
	display: inline-block;
	padding: 10px 14px;
	border-radius: 8px;
	border: 1px solid transparent;
	cursor: pointer;
	text-decoration: none;
	font-size: 14px;
}

.btn-primary {
	background: #4f46e5;
	color: #fff;
	width: 90%;
	text-align: center;
}

.btn-primary-search {
	background: #4f46e5;
	color: #fff;
	width: 85%;
	text-align: center;
}

.btn-secondary {
	background: #fff;
	color: #111827;
	border-color: #d7dce2;
	width: 90%;
	text-align: center;
	margin-top: 10px;
}

.hint {
	font-size: 13px;
	color: #6b7280;
	margin: 6px 0 14px;
}

.footer {
	background: #1f2328;
	color: #cfd6dd;
	padding: 12px 18px;
	font-size: 13px;
	display: flex;
	justify-content: space-between;
	margin-top: 235px;
}

@media (max-width: 820px) {
	.grid-two {
		grid-template-columns: 1fr;
	}
}
</style>
</head>

<body>

	<div class="topbar">
		<div class="brand">Flight Reservation</div>
		<div class="nav">
			
			
			<c:choose>
				<c:when test="${not empty LOGGED_IN_USER}">

					<a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
					<a href="${pageContext.request.contextPath}/auth/logout">Logout</a>
				</c:when>
				<c:otherwise>
					<a href="${pageContext.request.contextPath}/auth/login">Login</a>
					<a href="${pageContext.request.contextPath}/auth/signup">Sign Up</a>
				</c:otherwise>
			</c:choose>
		</div>
	</div>

	<div class="wrap">
		<div class="grid ${not empty LOGGED_IN_USER ? 'grid-one' : 'grid-two'}">
			<!-- Search Flights -->
			<div class="card">
				<h3>Search Flights</h3>

				<form method="post" action="${pageContext.request.contextPath}/public/flights">
					<label class="label">From</label> 
					<input class="input" name="source" placeholder="Enter departure city" required>

					<label class="label">To</label> 
					<input class="input" name="destination" placeholder="Enter destination city" required>

					<div style="margin-top: 14px;">
						<button class="btn btn-primary-search" type="submit">Search Flights</button>
					</div>
				</form>
			</div>

			<!-- User/Admin Actions (only show if NOT logged in) -->
			<c:if test="${empty LOGGED_IN_USER}">
				<div class="card">
					<h3>User Actions</h3>
					<p class="hint">Please login to book flights and access your account.</p>
					<a class="btn btn-primary" href="${pageContext.request.contextPath}/auth/login">Login</a>
					<a class="btn btn-secondary" href="${pageContext.request.contextPath}/auth/signup">Sign Up</a>
				</div>
			</c:if>
		</div>
	</div>

	<div class="footer">
		<div>Flight Reservation System</div>
		<div>© 2026 Flight Reservation. All rights reserved.</div>
	</div>

</body>
</html>
