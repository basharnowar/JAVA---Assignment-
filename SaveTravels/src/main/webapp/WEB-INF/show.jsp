<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expense Details</title>
</head>
<body>

	<h1><c:out value="${travel.expense}" /></h1>

	<h2><a href="/">Back</a> | <a href="/travels/${travel.id}/edit">Edit</a></h2>

	<table>
		<tr>
			<td>Expense</td>
			<td><c:out value="${travel.expense}" /></td>
		</tr>
		<tr>
			<td>Vendor</td>
			<td><c:out value="${travel.vendor}" /></td>
		</tr>
		<tr>
			<td>Amount</td>
			<td><c:out value="${travel.amount}" /></td>
		</tr>
		<tr>
			<td>Description</td>
			<td><c:out value="${travel.description}" /></td>
		</tr>
		<tr>
			<td>Created At</td>
			<td><c:out value="${travel.createdAt}" /></td>
		</tr>
		<tr>
			<td>Updated At</td>
			<td><c:out value="${travel.updatedAt}" /></td>
		</tr>
	</table>

</body>
</html>
