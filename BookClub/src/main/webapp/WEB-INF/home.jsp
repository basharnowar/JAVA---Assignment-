<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<div class="max-w-4xl mx-auto p-8">

	<div class="flex justify-between items-center mb-8">
		<div>
			<h1 class="text-2xl font-bold">Welcome, <c:out value="${user.userName}" /></h1>
			<p class="text-sm text-gray-500">You are logged in as <c:out value="${user.email}" /></p>
		</div>
		<a href="/logout" class="text-sm text-blue-600 hover:underline">Log out</a>
	</div>

	<a href="/addbook"
		class="inline-block bg-blue-600 text-white rounded px-5 py-2 font-medium hover:bg-blue-700 mb-6">
		+ Add a book to my shelf
	</a>

	<div class="bg-white rounded-lg shadow p-6">

		<table class="w-full text-left">
			<thead>
				<tr class="border-b">
					<th class="py-2 px-3 text-sm font-medium text-gray-500">ID</th>
					<th class="py-2 px-3 text-sm font-medium text-gray-500">Title</th>
					<th class="py-2 px-3 text-sm font-medium text-gray-500">Author</th>
					<th class="py-2 px-3 text-sm font-medium text-gray-500">Posted by</th>
					<th class="py-2 px-3 text-sm font-medium text-gray-500"></th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="one" items="${book}">
					<tr class="border-b">
						<td class="py-3 px-3 text-gray-400"><c:out value="${one.id}" /></td>
						<td class="py-3 px-3">
							<a href="/books/${one.id}" class="text-blue-600 hover:underline">
								<c:out value="${one.title}" />
							</a>
						</td>
						<td class="py-3 px-3"><c:out value="${one.author}" /></td>
						<td class="py-3 px-3"><c:out value="${one.user.userName}" /></td>
						<%-- <td class="py-3 px-3 text-right">
							<c:if test="${one.user.id == user.id}">
								<a href="/books/${one.id}/edit" class="text-sm text-blue-600 hover:underline">Edit</a>
							</c:if>
						</td> --%>
					</tr>
				</c:forEach>
			</tbody>
		</table>

		<c:if test="${empty book}">
			<p class="text-gray-400 italic py-4 px-3">No books on the shelf yet.</p>
		</c:if>

	</div>
</div>

</body>
</html>