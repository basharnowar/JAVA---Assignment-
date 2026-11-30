<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Travel!</title>
</head>
<body>

	  <%-- <h1>Edit <c:out value="${burger.name}"/></h1> --%>
	  
	  <h2><a href="/">Cancel</a></h2>


	<form:form action="/travels/${travel.id}/edit" method="post" modelAttribute="travel">
	<input type="hidden" name="_method" value="put">
	<form:hidden path="id"/>

		<p>
			<form:label path="expense">Expense</form:label>
			<form:errors path="expense" />
			<form:input path="expense" />
		</p>


		<p>
			<form:label path="vendor">vendor</form:label>
			<form:errors path="vendor" />
			<form:input path="vendor" />
		</p>


		<p>
			<form:label path="amount">amount</form:label>
			<form:errors path="amount" />
			<form:input path="amount" />
		</p>

		<p>
			<form:label path="description">Description</form:label>
			<form:errors path="description" />
			<form:textarea path="description" rows="3" cols="30" />
		</p>

	

		<input type="submit" value="Update!" />




	</form:form>
</body>
</html>