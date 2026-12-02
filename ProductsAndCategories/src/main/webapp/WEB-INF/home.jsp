<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix = "c" uri = "http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>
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

	<span class="flake" style="left:5%;  font-size:14px; animation-duration:11s; animation-delay:0s">&#10052;</span>
	<span class="flake" style="left:14%; font-size:20px; animation-duration:14s; animation-delay:2s">&#10052;</span>
	<span class="flake" style="left:23%; font-size:12px; animation-duration:9s;  animation-delay:4s">&#10052;</span>
	<span class="flake" style="left:33%; font-size:18px; animation-duration:13s; animation-delay:1s">&#10052;</span>
	<span class="flake" style="left:42%; font-size:14px; animation-duration:10s; animation-delay:6s">&#10052;</span>
	<span class="flake" style="left:51%; font-size:22px; animation-duration:16s; animation-delay:3s">&#10052;</span>
	<span class="flake" style="left:60%; font-size:13px; animation-duration:12s; animation-delay:5s">&#10052;</span>
	<span class="flake" style="left:69%; font-size:17px; animation-duration:15s; animation-delay:0s">&#10052;</span>
	<span class="flake" style="left:78%; font-size:12px; animation-duration:10s; animation-delay:7s">&#10052;</span>
	<span class="flake" style="left:87%; font-size:19px; animation-duration:13s; animation-delay:2s">&#10052;</span>
	<span class="flake" style="left:94%; font-size:15px; animation-duration:11s; animation-delay:4s">&#10052;</span>

	<div class="relative z-10 max-w-5xl mx-auto px-6 py-14">

		<div class="text-center mb-10">
			<h1 class="text-5xl font-serif font-bold tracking-tight">
				<span class="text-red-400">Products</span>
				<span class="text-white/40 mx-2">&amp;</span>
				<span class="text-emerald-400">Categories</span>
			</h1>
			<p class="text-slate-400 mt-3">&#10052; Everything in its place, wrapped and ready &#10052;</p>
		</div>

		<div class="flex flex-col sm:flex-row gap-4 justify-center mb-12">
			<a href="/addproduct"
				class="bg-red-600 hover:bg-red-700 text-white rounded-full px-8 py-3 font-medium text-center shadow-lg shadow-red-900/40 transition-colors">
				New Product
			</a>
			<a href="/addcategory"
				class="bg-emerald-600 hover:bg-emerald-700 text-white rounded-full px-8 py-3 font-medium text-center shadow-lg shadow-emerald-900/40 transition-colors">
				New Category
			</a>
		</div>

		<div class="flex flex-col md:flex-row gap-8">

			<div class="flex-1 bg-white/5 backdrop-blur rounded-2xl border border-white/10 p-8">
				<h2 class="text-xl font-semibold mb-5 flex items-center gap-2">
					<span class="text-red-400">&#127873;</span> Products
				</h2>
				<ul class="space-y-1">
					<c:forEach var="product" items="${products}">
						<li>
							<a href="/productdetails/${product.id}"
								class="block px-4 py-3 rounded-lg text-slate-200 hover:bg-white/10 hover:text-white transition-colors">
								<c:out value="${product.name}"/>
							</a>
						</li>
					</c:forEach>
				</ul>
				<c:if test="${empty products}">
					<p class="text-slate-500 italic px-4 py-3">Nothing under the tree yet.</p>
				</c:if>
			</div>

			<div class="flex-1 bg-white/5 backdrop-blur rounded-2xl border border-white/10 p-8">
				<h2 class="text-xl font-semibold mb-5 flex items-center gap-2">
					<span class="text-emerald-400">&#127876;</span> Categories
				</h2>
				<ul class="space-y-1">
					<c:forEach var="category" items="${categories}">
						<li>
							<a href="/categorydetails/${category.id}"
								class="block px-4 py-3 rounded-lg text-slate-200 hover:bg-white/10 hover:text-white transition-colors">
								<c:out value="${category.name}"/>
							</a>
						</li>
					</c:forEach>
				</ul>
				<c:if test="${empty categories}">
					<p class="text-slate-500 italic px-4 py-3">No categories yet.</p>
				</c:if>
			</div>

		</div>

	</div>

</body>
