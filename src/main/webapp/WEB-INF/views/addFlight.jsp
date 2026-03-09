<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Flight - Flight Reservation</title>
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

.wrap {
	max-width: 500px;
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

.card {
	background: #fff;
	border: 1px solid #e6e8ec;
	border-radius: 10px;
	padding: 24px;
	box-shadow: 0 1px 2px rgba(0, 0, 0, .04);
}

/* Alert Messages */
.alert {
	padding: 12px 16px;
	border-radius: 6px;
	margin-bottom: 20px;
	font-size: 14px;
}

.alert-success {
	background: #dcfce7;
	color: #16a34a;
	border: 1px solid #bbf7d0;
}

.alert-error {
	background: #fee2e2;
	color: #dc2626;
	border: 1px solid #fecaca;
}

/* Form Fields */
.field {
	margin-bottom: 20px;
	margin-right: 20px;
}

.form-row {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 40px; /* ✅ Fixed gap */
	margin-bottom: 20px;
}

.label {
	display: block;
	color: #1f2937;
	font-weight: 600;
	margin-bottom: 6px;
	font-size: 14px;
}

.required {
	color: #ef4444;
	margin-left: 2px;
}

.input {
	width: 100%;
	padding: 14px 16px;
	border: 1px solid #d1d5db;
	border-radius: 6px;
	font-size: 14px;
	font-family: inherit;
	transition: all 0.2s;
	background: #fff;
}

.input:focus {
	outline: none;
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

.input::placeholder {
	color: #9ca3af;
}

/* Error Messages */
.error-message {
	color: #ef4444;
	font-size: 13px;
	margin-top: 4px;
	display: none;
}

.input:invalid:not(:placeholder-shown)+.error-message {
	display: block;
}

.spring-error {
	color: #ef4444;
	font-size: 13px;
	margin-top: 4px;
	display: block;
}

.info-text {
	font-size: 13px;
	color: #6b7280;
	margin-top: 4px;
	font-style: italic;
}

/* Buttons */
.btn-group {
	display: flex;
	gap: 12px;
	justify-content: flex-end;
	margin-top: 24px;
	padding-top: 24px;
	border-top: 1px solid #e6e8ec;
}

.btn {
	padding: 10px 20px;
	border: none;
	border-radius: 6px;
	font-size: 14px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.2s;
	text-decoration: none;
	display: inline-block;
}

.btn-primary {
	background: #2563eb;
	color: white;
}

.btn-primary:hover {
	background: #1d4ed8;
}

.btn-secondary {
	background: #6b7280;
	color: white;
}

.btn-secondary:hover {
	background: #4b5563;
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

/* Responsive */
@media ( max-width : 768px) {
	.form-row {
		grid-template-columns: 1fr;
	}
	.user-info {
		font-size: 12px;
	}
	.back-btn, .logout-btn {
		padding: 5px 10px;
		font-size: 12px;
	}
	.btn-group {
		flex-direction: column;
	}
	.btn {
		width: 100%;
	}
}
</style>
</head>

<body>
	<!-- Topbar -->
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

	<!-- Main Content -->
	<div class="wrap">
		<div class="header">
			<h1>Add New Flight</h1>
			<p>Fill in the flight details below</p>
		</div>

		<div class="card">
			<!-- Success Message -->
			<c:if test="${not empty successMessage}">
				<div class="alert alert-success">${successMessage}</div>
			</c:if>

			<!-- Error Message -->
			<c:if test="${not empty errorMessage}">
				<div class="alert alert-error">${errorMessage}</div>
			</c:if>

			<!-- Flight Form -->
			<form:form
				action="${pageContext.request.contextPath}/admin/addflight"
				method="post" modelAttribute="flight">

				<!-- Flight Number -->
				<div class="field">
					<label class="label"> Flight Number <span class="required">*</span>
					</label>
					<form:input path="flightNumber" cssClass="input"
						placeholder="e.g., AI505 or BA1234" required="required"
						pattern="[A-Z]{2}[0-9]{3,4}" minlength="5" maxlength="6"
						cssStyle="text-transform: uppercase;" />
					<span class="error-message">Flight number must be 2
						uppercase letters + 3-4 digits (e.g., AI505)</span>
					<form:errors path="flightNumber" cssClass="spring-error" />
				</div>

				<!-- Source and Destination -->
				<div class="form-row">
					<div class="field">
						<label class="label"> Source City <span class="required">*</span>
						</label>
						<form:input path="source" cssClass="input"
							placeholder="e.g., Delhi" required="required"
							pattern="[a-zA-Z\s]{2,50}" minlength="2" maxlength="50" />
						<span class="error-message">Source city must contain only
							letters (2-50 characters)</span>
						<form:errors path="source" cssClass="spring-error" />
					</div>
					<div class="field">
						<label class="label"> Destination City <span
							class="required">*</span>
						</label>
						<form:input path="destination" cssClass="input"
							placeholder="e.g., Mumbai" required="required"
							pattern="[a-zA-Z\s]{2,50}" minlength="2" maxlength="50" />
						<span class="error-message">Destination city must contain
							only letters (2-50 characters)</span>
						<form:errors path="destination" cssClass="spring-error" />
					</div>
				</div>

				<!-- Departure and Arrival Time -->
				<div class="form-row">
					<div class="field">
						<label class="label"> Departure Time <span
							class="required">*</span>
						</label>
						<form:input path="departureTime" type="time" cssClass="input"
							placeholder=" " required="required" />
						<form:errors path="departureTime" cssClass="spring-error" />
					</div>
					<div class="field">
						<label class="label"> Arrival Time <span class="required">*</span>
						</label>
						<form:input path="arrivalTime" type="time" cssClass="input"
							placeholder=" " required="required" />
						<form:errors path="arrivalTime" cssClass="spring-error" />
					</div>
				</div>

				<!-- Capacity and Price -->
				<div class="form-row">
					<div class="field">
						<label class="label"> Capacity (Total Seats) <span
							class="required">*</span>
						</label>
						<form:input path="capacity" type="number" cssClass="input"
							placeholder="e.g., 80" required="required" min="1" max="1000" />
						<span class="error-message">Value must be greater than 0</span>
						<form:errors path="capacity" cssClass="spring-error" />
					</div>
					<div class="field">
						<label class="label"> Price per Seat (₹) <span
							class="required">*</span>
						</label>
						<form:input path="pricePerSeat" type="number" step="0.01"
							cssClass="input" placeholder="e.g., 4500.00" required="required"
							min="0.01" max="999999.99" />
						<span class="error-message">Price must be greater than
							₹0.00</span>
						<form:errors path="pricePerSeat" cssClass="spring-error" />
					</div>
				</div>

				<!-- Action Buttons -->
				<div class="btn-group">
					<a href="${pageContext.request.contextPath}/admin/dashboard"
						class="btn btn-secondary">Cancel</a>
					<button type="submit" class="btn btn-primary">Add Flight</button>
				</div>
			</form:form>
		</div>
	</div>

	<!-- Footer -->
	<div class="footer">
		<div>Flight Reservation System</div>
		<div>© 2026 Flight Reservation. All rights reserved.</div>
	</div>
</body>
</html>
