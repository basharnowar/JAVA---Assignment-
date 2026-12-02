<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Category Details</title>
<script src="https://cdn.tailwindcss.com"></script>
<style>
	@keyframes fall {
		0%   { transform: translateY(-10vh) translateX(0); opacity: 0; }
		10%  { opacity: 1; }
		90%  { opacity: 1; }
		100% { transform: translateY(105vh) translateX(40px); opacity: 0; }
	}
	.flake {
		position: fixed;
		top: 0;
		color: #ffffff;
		pointer-events: none;
		animation-name: fall;
		animation-timing-function: linear;
		animation-iteration-count: infinite;
		z-index: 0;
	}
</style>
</head>
<body class="min-h-screen bg-gradient-to-b from-[#0b1026] via-[#132046] to-[#0b1026] text-white">

	<span class="flake" style="left:6%;  font-size:14px; animation-duration:11s; animation-delay:0s">&#10052;</span>
	<span class="flake" style="left:17%; font-size:20px; animation-duration:14s; animation-delay:2s">&#10052;</span>
	<span class="flake" style="left:28%; font-size:12px; animation-duration:9s;  animation-delay:4s">&#10052;</span>
	<span class="flake" style="left:39%; font-size:18px; animation-duration:13s; animation-delay:1s">&#10052;</span>
	<span class="flake" style="left:50%; font-size:14px; animation-duration:10s; animation-delay:6s">&#10052;</span>
	<span class="flake" style="left:61%; font-size:22px; animation-duration:16s; animation-delay:3s">&#10052;</span>
	<span class="flake" style="left:72%; font-size:13px; animation-duration:12s; animation-delay:5s">&#10052;</span>
	<span class="flake" style="left:83%; font-size:17px; animation-duration:15s; animation-delay:0s">&#10052;</span>
	<span class="flake" style="left:93%; font-size:15px; animation-duration:11s; animation-delay:4s">&#10052;</span>

	<div class="relative z-10 max-w-3xl mx-auto px-6 py-12">

		<a href="/" class="text-slate-400 text-sm hover:text-emerald-400 transition-colors">&larr; Back</a>

		<div class="bg-white/5 backdrop-blur rounded-2xl border border-white/10 p-8 mt-4">
			<p class="text-emerald-400 text-sm uppercase tracking-widest mb-2">Category</p>
			<h1 class="text-4xl font-serif font-bold"><c:out value="${category.name}"/></h1>
		</div>

		<div class="bg-white/5 backdrop-blur rounded-2xl border border-white/10 p-8 mt-6">

			<h2 class="text-xl font-semibold mb-5 flex items-center gap-2">
				<span class="text-red-400">&#127873;</span> Products
			</h2>

			<ul class="space-y-1">
				<c:forEach var="one" items="${category.products}">
					<li class="px-4 py-3 rounded-lg bg-white/5 text-slate-200">
						<c:out value="${one.name}"/>
					</li>
				</c:forEach>
			</ul>

			<c:if test="${empty category.products}">
				<p class="text-slate-500 italic px-4 py-3">Nothing in this category yet.</p>
			</c:if>

		</div>

		<div class="bg-white/5 backdrop-blur rounded-2xl border border-white/10 p-8 mt-6">

			<h2 class="text-xl font-semibold mb-5 flex items-center gap-2">
				<span class="text-emerald-400">&#127876;</span> Add Product
			</h2>

			<form action="/categorydetails/${category.id}" method="post" class="flex flex-col sm:flex-row gap-3">
				<select name="productId"
					class="flex-1 bg-[#132046] border border-white/20 rounded-lg px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-emerald-500">
					<c:forEach var="one" items="${notInProducts}">
						<option value="${one.id}" class="bg-[#132046]"><c:out value="${one.name}"/></option>
					</c:forEach>
				</select>
				<input type="submit" value="Add"
					class="bg-emerald-600 hover:bg-emerald-700 text-white rounded-lg px-8 py-3 font-medium shadow-lg shadow-emerald-900/40 transition-colors cursor-pointer"/>
			</form>

		</div>

	</div>

</body>
</html>