<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
:root {
	--bg: #f6f7fb;
	--card: #ffffff;
	--border: #e6e8ef;
	--text: #1f2937;
	--muted: #6b7280;
	--primary: #1976d2;
	--primary-dark: #1565c0;
	--danger: #d32f2f;
	--shadow: 0 6px 18px rgba(16, 24, 40, .08);
	--radius: 10px;
}

* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, Helvetica, sans-serif;
	background: var(--bg);
	color: var(--text);
}

.wrap {
	max-width: 980px;
	margin: 32px auto;
	padding: 0 16px;
}

.card {
	background: var(--card);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	box-shadow: var(--shadow);
	overflow: hidden;
}

.card-hd {
	padding: 18px 20px 10px 20px;
	border-bottom: 1px solid var(--border);
}

.title {
	font-size: 28px;
	font-weight: 700;
	margin: 0;
	line-height: 1.2;
}

.subtitle {
	margin: 6px 0 0 0;
	color: var(--muted);
	font-size: 14px;
}

.card-bd {
	padding: 18px 20px 22px 20px;
}

.row {
	margin-top: 14px;
}

label {
	display: block;
	font-weight: 600;
	margin-bottom: 8px;
	color: #111827;
}

.req {
	color: var(--danger);
	margin-left: 4px;
}

input[type="text"], input[type="number"], select {
	width: 100%;
	height: 44px;
	padding: 10px 12px;
	border: 1px solid var(--border);
	border-radius: 8px;
	font-size: 14px;
	outline: none;
	background: #fff;
}

input[type="text"]:focus, input[type="number"]:focus, select:focus {
	border-color: rgba(25, 118, 210, .55);
	box-shadow: 0 0 0 3px rgba(25, 118, 210, .12);
}

.error {
	margin-top: 6px;
	color: var(--danger);
	font-size: 13px;
}

.btn {
	width: 100%;
	height: 46px;
	border: none;
	border-radius: 8px;
	background: var(--primary);
	color: #fff;
	font-weight: 700;
	font-size: 15px;
	cursor: pointer;
	margin-top: 18px;
}

.btn:hover {
	background: var(--primary-dark);
}

.footer {
	margin-top: 18px;
	padding-top: 14px;
	border-top: 1px solid var(--border);
	color: var(--muted);
	font-size: 14px;
}

/* Optional alert area (if you set model attribute "error") */
.alert {
	margin-top: 14px;
	padding: 12px 12px;
	border-radius: 8px;
	border: 1px solid rgba(211, 47, 47, .25);
	background: rgba(211, 47, 47, .06);
	color: var(--danger);
	font-size: 14px;
}
</style>
</head>

<body>
	<div class="wrap">
		<div class="card">

			<div class="card-hd">
				<h1 class="title">Add Passenger ${currentIndex}</h1>
				<div class="subtitle">Remaining passengers:
					${remainingPassengers}</div>
			</div>

			<div class="card-bd">
				<c:if test="${not empty error}">
					<div class="alert">${error}</div>
				</c:if>

				<form:form method="post" modelAttribute="passengerForm"
					action="${pageContext.request.contextPath}/passenger/add?bookingId=${bookingId}">
		
					

					<div class="row">
						<label>Passenger Name <span class="req">*</span></label>
						<form:input path="passengerName" type="text"
							placeholder="Enter full name" />
						<form:errors path="passengerName" cssClass="error" />
					</div>

					<div class="row">
						<label>Age <span class="req">*</span></label>
						<form:input path="age" type="number" min="1" max="120" />
						<form:errors path="age" cssClass="error" />
					</div>

					<div class="row">
						<label>Gender <span class="req">*</span></label>
						<form:select path="gender">
							<form:option value="" label="Select Gender" />
							<form:option value="MALE" label="Male" />
							<form:option value="FEMALE" label="Female" />
							<form:option value="OTHER" label="Other" />
						</form:select>
						<form:errors path="gender" cssClass="error" />
					</div>

					<button class="btn" type="submit">
						<c:choose>
							<c:when test="${currentIndex lt totalPassengers}">Add Passenger &amp; Continue</c:when>
							<c:otherwise>Complete Booking</c:otherwise>
						</c:choose>
					</button>

					<div class="footer">Passenger ${currentIndex} of
						${totalPassengers}</div>

				</form:form>
			</div>

		</div>
	</div>
</body>
</html>