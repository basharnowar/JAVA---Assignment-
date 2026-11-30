<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Details</title>
</head>
<body>

	<!-- A show page has no form at all. It just prints the object
	     that the route put in the model under the key "book". -->
	<h1><c:out value="${book.title}"/></h1>

	<p><strong>Language:</strong> <c:out value="${book.language}"/></p>
	<p><strong>Pages:</strong> <c:out value="${book.numberOfPages}"/></p>
	<p><strong>Description:</strong> <c:out value="${book.description}"/></p>

	<p>
		<a href="/books/${book.id}/edit">Edit this book</a> |
		<a href="/books">Back to all books</a>
	</p>

</body>
</html>
