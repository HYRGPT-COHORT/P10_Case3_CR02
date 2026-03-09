<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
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
	max-width: 900px;
	margin: 28px auto;
	padding: 0 18px;
	display: flex;
	justify-content: center
}

.card {
	width: 520px;
	background: #fff;
	border: 1px solid #e5e7eb;
	border-radius: 10px;
	padding: 18px
}

.pill {
	display: inline-block;
	background: #eef2ff;
	color: #3730a3;
	padding: 6px 10px;
	border-radius: 999px;
	font-weight: 700
}

.muted {
	color: #6b7280;
	font-size: 13px;
	margin-top: 6px
}

.field {
	margin-top: 12px
}

.label {
	display: block;
	margin-bottom: 6px;
	font-size: 13px;
	color: #374151
}

.input {
	width: 90%;
	padding: 10px 12px;
	border: 1px solid #d1d5db;
	border-radius: 8px
}

.err {
	color: #b42318;
	font-size: 12px;
	margin-top: 6px;
	display: block
}

.btn {
	width: 100%;
	margin-top: 16px;
	padding: 10px 12px;
	border: 0;
	border-radius: 8px;
	background: #4f46e5;
	color: #fff;
	font-weight: 700;
	cursor: pointer
}

.btn:hover {
	background: #4338ca
}

.btn2 {
	display: block;
	text-align: center;
	margin-top: 10px;
	padding: 10px 12px;
	border: 1px solid #d1d5db;
	border-radius: 8px;
	text-decoration: none;
	color: #111827;
	font-weight: 700;
	background: #fff
}

.btn2:hover {
	background: #f3f4f6
}
</style>
</head>
<body>

	<div class="bar">
		<div>
			<b>Flight Reservation</b>
		</div>
		<div>
			<a href="<c:url value='/dashboard'/>">Dashboard</a> <a
				href="<c:url value='/auth/logout'/>">Logout</a>
		</div>
	</div>

	<div class="wrap">
		<div class="card">
			<h3 style="margin: 0 0 14px 0;">Book Flight</h3>
           
			<div>
				<span class="pill">Flight: ${flightNumber}</span>
				<div class="muted">Select journey date and passengers.</div>
			</div>

			<form:form method="post" modelAttribute="bookFlightForm"
				action="${pageContext.request.contextPath}/booking/new?flightId=${flightId}">

				<div class="field">
					<label class="label">Journey date</label>
					<form:input path="journeyDate" type="date" cssClass="input"
						required="required" />
					<form:errors path="journeyDate" cssClass="err" />
				</div>

				<div class="field">
					<label class="label">Number of passengers</label>
					<form:input path="passengers" type="number" cssClass="input"
						min="1" required="required" />
					<div class="muted">Maximum ${availableSeats} passenger(s)
						allowed</div>
					<form:errors path="passengers" cssClass="err" />
				</div>

				<button class="btn" type="submit">Book Now</button>
				<a class="btn2" href="<c:url value='/dashboard'/>">Back to
					Dashboard</a>
			</form:form>
		</div>
	</div>

</body>
</html>