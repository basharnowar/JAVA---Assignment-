<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Books</title>
</head>
<body>
	<h1>All Books</h1>
	<a href="/books/new">Add a book</a>

	<table>
		<thead>
			<tr>
				<th>ID</th>
				<th>Title</th>
				<th>Language</th>
				<th>Number of Pages</th>
				<th>Actions</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="one" items="${books}">
				<tr>
					<td><c:out value="${one.id}"/></td>
					<!-- the id rides in the URL: this is how the user reaches one book -->
					<td><a href="/books/${one.id}"><c:out value="${one.title}"/></a></td>
					<td><c:out value="${one.language}"></c:out></td>
					<td><c:out value="${one.numberOfPages}"></c:out></td>
					<td>
						<a href="/books/${one.id}/edit">Edit</a>

						<!-- Delete needs a form, not a link: a browser can only send
						     GET or POST, so the hidden _method turns it into DELETE. -->
						<form action="/books/${one.id}" method="post" style="display:inline">
							<input type="hidden" name="_method" value="delete">
							<input type="submit" value="Delete">
						</form>
					</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>
</body>
</html>
