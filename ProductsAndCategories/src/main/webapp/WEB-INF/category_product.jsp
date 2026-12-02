<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Details</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">

<div class="max-w-3xl mx-auto px-6 py-10">

	<a href="/" class="text-sm text-blue-600 hover:underline">&larr; Back</a>

	<div class="bg-white rounded-lg shadow p-8 mt-4">

		<h1 class="text-3xl font-bold"><c:out value="${product.name}"/></h1>

		<p class="text-gray-600 mt-2"><c:out value="${product.description}"/></p>
		<p class="text-2xl font-semibold text-blue-600 mt-4">$<c:out value="${product.price}"/></p>

	</div>

	<div class="bg-white rounded-lg shadow p-8 mt-6">

		<h2 class="text-xl font-semibold mb-4">Categories</h2>

		<table class="w-full text-left">
			<thead>
				<tr class="border-b border-gray-200">
					<th class="py-2 text-sm font-medium text-gray-500 uppercase tracking-wide">Name</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="one" items="${product.categories}">
					<tr class="border-b border-gray-100">
						<td class="py-3"><c:out value="${one.name}"/></td>
					</tr>
				</c:forEach>
			</tbody>
		</table>

		<c:if test="${empty product.categories}">
			<p class="text-gray-400 italic py-3">No categories yet.</p>
		</c:if>

	</div>

	<div class="bg-white rounded-lg shadow p-8 mt-6">

		<h2 class="text-xl font-semibold mb-4">Add Category</h2>

		<form action="/productdetails/${product.id}" method="post" class="flex gap-3">
			<select name="categoryId"
				class="flex-1 border border-gray-300 rounded px-3 py-2 bg-white focus:outline-none focus:ring-2 focus:ring-blue-500">
				<c:forEach var="one" items="${notInCategories}">
					<option value="${one.id}"><c:out value="${one.name}"/></option>
				</c:forEach>
			</select>
			<input type="submit" value="Add"
				class="bg-blue-600 text-white rounded px-6 py-2 font-medium hover:bg-blue-700 cursor-pointer"/>
		</form>

	</div>

</div>

</body>
</html>