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
	max-width: 980px;
	margin: 28px auto;
	padding: 0 18px;
	display: flex;
	justify-content: center;
}

.card {
	width: 420px;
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

.field {
	margin-top: 12px;
}

.label {
	font-size: 13px;
	color: #374151;
	margin: 0 0 6px;
	display: block;
}

.input, select {
	width: 90%;
	padding: 10px 12px;
	border: 1px solid #d7dce2;
	border-radius: 8px;
	outline: none;
	background: #fff;
}

.input:focus, select:focus {
	border-color: #4f46e5;
	box-shadow: 0 0 0 3px rgba(79, 70, 229, .12);
}


.msg {
	display: none;
	margin-top: 6px;
	font-size: 12px;
	color: #b42318;
}

.field input:invalid:focus ~ .msg.client {
	display: block;
}

.field input:invalid:not(:focus):not(:placeholder-shown) ~ .msg.client {
	display: block;
}

.field select:invalid:focus ~ .msg.client {
	display: block;
}


.field input:invalid:focus, .field input:invalid:not(:focus):not(:placeholder-shown),
	.field select:invalid:focus {
	border-color: #b42318;
	box-shadow: 0 0 0 3px rgba(180, 35, 24, .10);
}


.msg.server {
	display: block;
}

.btn {
	width: 100%;
	margin-top: 16px;
	padding: 10px 12px;
	border-radius: 8px;
	border: 0;
	cursor: pointer;
	background: #5b4bd8;
	color: #fff;
	font-weight: 600;
}

.btn:hover {
	background: #4f46e5;
}

.divider {
	margin-top: 14px;
	font-size: 13px;
	color: #6b7280;
	text-align: center;
}

.divider a {
	color: #4f46e5;
	text-decoration: none;
}

.divider a:hover {
	text-decoration: underline;
}

.footer {
	background: #1f2328;
	color: #cfd6dd;
	padding: 12px 18px;
	font-size: 13px;
	display: flex;
	justify-content: space-between;
	margin-top: 130px;
}
</style>
</head>

<body>
	<div class="topbar">
		<div class="brand">Flight Reservation</div>
		<div class="nav">
			<a href="<c:url value='/home'/>">Home</a> 
			<a href="<c:url value='/auth/login'/>">Login</a>
		</div>
	</div>

	<div class="wrap">
		<div class="card">
			<h3>Sign Up</h3>
            <div style="color:red;">${errorMessage }</div>
			<form:form method="post" modelAttribute="signUpForm"
				action="${pageContext.request.contextPath}/auth/signup">
				<div class="field">
					<label class="label">Email</label>
					<form:input path="email" cssClass="input" type="email"
						placeholder="Enter your email" required="required" />
					<form:errors path="email" cssClass="msg server" />
					<div class="msg client">Enter a valid email address</div>
				</div>

				<div class="field">
					<label class="label">Password</label>
					<form:password path="password" cssClass="input"
						placeholder="Enter your password" required="required"
						minlength="8" pattern="^(?=.*[A-Za-z])(?=.*\d).+$" />
					<form:errors path="password" cssClass="msg server" />
					<div class="msg client">Min 8 chars; include letters and
						numbers</div>
				</div>

				<div class="field">
					<label class="label">Role</label>
					<form:select path="role" cssClass="input" required="required">
						<form:option value="" label="-- Select Role --" />
						<form:option value="ADMIN" label="Admin" />
						<form:option value="USER" label="User" />
					</form:select>
					<form:errors path="role" cssClass="msg server" />
					<div class="msg client">Select Admin or User</div>
				</div>

				<button class="btn" type="submit">Sign Up</button>

				<div class="divider">
					Already have an account? <a href="<c:url value='/auth/login'/>">Login
						here</a>
				</div>
			</form:form>
		</div>
	</div>

	<div class="footer">
		<div>Flight Reservation System</div>
		<div>© 2026 Flight Reservation. All rights reserved.</div>
	</div>
</body>
</html>
