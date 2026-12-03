<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login and Registration</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<div class="max-w-4xl mx-auto p-8">

	<div class="text-center mb-8">
		<h1 class="text-3xl font-bold">Book Club</h1>
		<p class="text-gray-500 mt-1">Share what you're reading.</p>
	</div>

	<div class="flex flex-col md:flex-row gap-8">

		<div class="flex-1 bg-white rounded-lg shadow p-8">

			<h2 class="text-xl font-bold mb-6">Login</h2>

			<form:form action="/login" method="post" modelAttribute="newLogin">

				<div class="mb-4">
					<form:label path="email" cssClass="block text-sm font-medium mb-1">Email</form:label>
					<form:errors path="email" cssClass="block text-sm text-red-600 mb-1"/>
					<form:input path="email" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
				</div>

				<div class="mb-6">
					<form:label path="password" cssClass="block text-sm font-medium mb-1">Password</form:label>
					<form:errors path="password" cssClass="block text-sm text-red-600 mb-1"/>
					<form:password path="password" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
				</div>

				<input type="submit" value="Login"
					class="w-full bg-blue-600 text-white rounded py-2 font-medium hover:bg-blue-700 cursor-pointer"/>

			</form:form>
		</div>

		<div class="flex-1 bg-white rounded-lg shadow p-8">

			<h2 class="text-xl font-bold mb-6">Registration</h2>

			<form:form action="/register" method="post" modelAttribute="newUser">

				<div class="mb-4">
					<form:label path="userName" cssClass="block text-sm font-medium mb-1">User name</form:label>
					<form:errors path="userName" cssClass="block text-sm text-red-600 mb-1"/>
					<form:input path="userName" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
				</div>

				<div class="mb-4">
					<form:label path="email" cssClass="block text-sm font-medium mb-1">Email</form:label>
					<form:errors path="email" cssClass="block text-sm text-red-600 mb-1"/>
					<form:input path="email" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
				</div>

				<div class="mb-4">
					<form:label path="password" cssClass="block text-sm font-medium mb-1">Password</form:label>
					<form:errors path="password" cssClass="block text-sm text-red-600 mb-1"/>
					<form:password path="password" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
				</div>

				<div class="mb-6">
					<form:label path="confirm" cssClass="block text-sm font-medium mb-1">Confirm password</form:label>
					<form:errors path="confirm" cssClass="block text-sm text-red-600 mb-1"/>
					<form:password path="confirm" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
				</div>

				<input type="submit" value="Register"
					class="w-full bg-green-600 text-white rounded py-2 font-medium hover:bg-green-700 cursor-pointer"/>

			</form:form>
		</div>

	</div>
</div>

</body>
</html>