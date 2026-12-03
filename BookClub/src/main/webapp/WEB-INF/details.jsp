<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Details</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<div class="max-w-2xl mx-auto p-8">

    <a href="/home" class="text-sm text-blue-600 hover:underline">&larr; Go back to the shelves</a>

    <div class="bg-white rounded-lg shadow p-8 mt-4">

        <h1 class="text-2xl font-bold mb-1"><c:out value="${book.title}"/></h1>
        <p class="text-gray-500 mb-6">
             <c:out value="${book.user.userName}"/>
            &middot;  by <c:out value="${book.author}"/>
        </p>

        <h2 class="text-sm font-medium text-gray-500 uppercase tracking-wide mb-2">Thoughts</h2>
        <p class="text-gray-800 leading-relaxed mb-8"><c:out value="${book.thoughts}"/></p>

        <a href="/books/${book.id}/edit"
            class="inline-block bg-blue-600 text-white rounded px-6 py-2 font-medium hover:bg-blue-700">
            Edit
        </a>
        
        	<form action="/books/${book.id}" method="post" class="inline-block bg-blue-600 text-white rounded px-6 py-2 font-medium hover:bg-blue-700">
							<input type="hidden" name="_method" value="delete">
							<input type="submit" value="Delete">
						</form>

    </div>
</div>

</body>
</html>