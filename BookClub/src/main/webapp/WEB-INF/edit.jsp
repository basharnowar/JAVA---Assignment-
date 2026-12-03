<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<div class="max-w-lg mx-auto p-8">

    <a href="/home" class="text-sm text-blue-600 hover:underline">&larr; Go back to your shelves</a>

    <div class="bg-white rounded-lg shadow p-8 mt-4">

        <h1 class="text-2xl font-bold mb-6">Change your Entry</h1>

        <form:form action="/books/${book.id}" method="post" modelAttribute="book">
            <input type="hidden" name="_method" value="put">

            <div class="mb-4">
                <form:label path="title" cssClass="block text-sm font-medium mb-1">Title</form:label>
                <form:errors path="title" cssClass="block text-sm text-red-600 mb-1"/>
                <form:input path="title" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
            </div>

            <div class="mb-4">
                <form:label path="author" cssClass="block text-sm font-medium mb-1">Author</form:label>
                <form:errors path="author" cssClass="block text-sm text-red-600 mb-1"/>
                <form:input path="author" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
            </div>

            <div class="mb-6">
                <form:label path="thoughts" cssClass="block text-sm font-medium mb-1">My thoughts</form:label>
                <form:errors path="thoughts" cssClass="block text-sm text-red-600 mb-1"/>
                <form:textarea path="thoughts" rows="4" cssClass="w-full border border-gray-300 rounded px-3 py-2"/>
            </div>

            <input type="submit" value="Submit"
                class="w-full bg-blue-600 text-white rounded py-2 font-medium hover:bg-blue-700 cursor-pointer"/>

        </form:form>

    </div>
</div>

</body>
</html>