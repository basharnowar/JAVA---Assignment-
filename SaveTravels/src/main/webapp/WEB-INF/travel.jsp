<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Travel</title>
</head>
<body>

	<h1>Save Travels</h1>

	<table>
		<thead>
			<tr>
				<td>Expense</td>
				<td>Vendor</td>
				<td>amount</td>
				<td>Action!</td>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="travel" items="${travels}">
				<tr>
					<td><a href="/travels/${travel.id}"><c:out value="${travel.expense}" /></a></td>
					<td><c:out value="${travel.vendor}" /></td>
					<td><c:out value="${travel.amount}" /></td>
					<td><a href="/travels/${travel.id}/edit">Edit</a></td>
					<td>
						<form action="/travels/${travel.id}" method="post">
							<input type="hidden" name="_method" value="delete" />
							<input type="submit" value="delete" />
						</form>
					</td>
				</tr>
			</c:forEach>
		</tbody>
		</table>


		<h2>Add an Expense</h2>

		<form:form action="/" method="post" modelAttribute="travel">


			<p>
				<form:label path="expense">Travel Charger</form:label>
				<form:errors path="expense" />
				<form:input path="expense" />
			</p>


			<p>
				<form:label path="vendor">vendor</form:label>
				<form:errors path="vendor" />
				<form:input path="vendor" />
			</p>


			<p>
				<form:label path="amount">Amount</form:label>
				<form:errors path="amount" />
				<form:input path="amount" />
			</p>


			<p>
				<form:label path="description">Description</form:label>
				<form:errors path="description" />
				<form:textarea path="description" rows="3" cols="30" />
			</p>



			<input type="submit" value="submit" />






		</form:form>
</body>
</html>