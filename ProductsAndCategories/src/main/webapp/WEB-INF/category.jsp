<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>New Category</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-gradient-to-b from-slate-900 via-slate-800 to-slate-900 flex items-center justify-center p-6">

	<div class="w-full max-w-md">

		<div class="bg-stone-50 rounded-2xl shadow-2xl border-t-4 border-amber-500 p-10">

			<h1 class="text-3xl font-serif font-semibold text-stone-800">New Category</h1>
			<p class="text-stone-500 text-sm mt-1 mb-8">Give it a name and it'll be waiting for you.</p>

			<form:form action="/addcategory" method="post" modelAttribute="category" cssClass="space-y-5">

				<div>
					<form:label path="name" cssClass="block text-sm font-medium text-stone-700 mb-2">Name</form:label>
					<form:errors path="name" cssClass="block text-sm text-red-600 mb-2"/>
					<form:input path="name" type="text"
						cssClass="w-full bg-white border border-stone-300 rounded-lg px-4 py-3 text-stone-800 focus:outline-none focus:ring-2 focus:ring-amber-500 focus:border-amber-500"/>
				</div>

				<input type="submit" value="Submit"
					class="w-full bg-amber-600 text-white rounded-lg py-3 font-medium tracking-wide hover:bg-amber-700 transition-colors cursor-pointer"/>

			</form:form>

		</div>

		<div class="text-center mt-6">
			<a href="/" class="text-stone-400 text-sm hover:text-amber-400 transition-colors">&larr; Go home</a>
		</div>

	</div>

</body>
</html>