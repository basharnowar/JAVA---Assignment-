<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>New Product</title>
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
<body class="min-h-screen bg-gradient-to-b from-[#0b1026] via-[#132046] to-[#0b1026] text-white flex items-center justify-center p-6">

	<span class="flake" style="left:7%;  font-size:14px; animation-duration:11s; animation-delay:0s">&#10052;</span>
	<span class="flake" style="left:19%; font-size:20px; animation-duration:14s; animation-delay:2s">&#10052;</span>
	<span class="flake" style="left:31%; font-size:12px; animation-duration:9s;  animation-delay:4s">&#10052;</span>
	<span class="flake" style="left:44%; font-size:18px; animation-duration:13s; animation-delay:1s">&#10052;</span>
	<span class="flake" style="left:57%; font-size:14px; animation-duration:10s; animation-delay:6s">&#10052;</span>
	<span class="flake" style="left:69%; font-size:22px; animation-duration:16s; animation-delay:3s">&#10052;</span>
	<span class="flake" style="left:81%; font-size:13px; animation-duration:12s; animation-delay:5s">&#10052;</span>
	<span class="flake" style="left:92%; font-size:17px; animation-duration:15s; animation-delay:0s">&#10052;</span>

	<div class="relative z-10 w-full max-w-lg">

		<div class="bg-white/5 backdrop-blur rounded-2xl border border-white/10 border-t-4 border-t-red-500 p-10">

			<p class="text-red-400 text-sm uppercase tracking-widest mb-2">&#127873; New</p>
			<h1 class="text-3xl font-serif font-bold mb-8">New Product</h1>

			<form:form action="/addproduct" method="post" modelAttribute="product" cssClass="space-y-5">

				<div>
					<form:label path="name" cssClass="block text-sm font-medium text-slate-300 mb-2">Name</form:label>
					<form:errors path="name" cssClass="block text-sm text-red-400 mb-2"/>
					<form:input path="name" type="text"
						cssClass="w-full bg-[#132046] border border-white/20 rounded-lg px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-red-500"/>
				</div>

				<div>
					<form:label path="description" cssClass="block text-sm font-medium text-slate-300 mb-2">Description</form:label>
					<form:errors path="description" cssClass="block text-sm text-red-400 mb-2"/>
					<form:input path="description" type="text"
						cssClass="w-full bg-[#132046] border border-white/20 rounded-lg px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-red-500"/>
				</div>

				<div>
					<form:label path="price" cssClass="block text-sm font-medium text-slate-300 mb-2">Price</form:label>
					<form:errors path="price" cssClass="block text-sm text-red-400 mb-2"/>
					<form:input path="price" type="number" min="0.01" step="0.01"
						cssClass="w-full bg-[#132046] border border-white/20 rounded-lg px-4 py-3 text-white focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-red-500"/>
				</div>

				<input type="submit" value="Submit"
					class="w-full bg-red-600 hover:bg-red-700 text-white rounded-lg py-3 font-medium tracking-wide shadow-lg shadow-red-900/40 transition-colors cursor-pointer"/>

			</form:form>

		</div>

		<div class="text-center mt-6">
			<a href="/" class="text-slate-400 text-sm hover:text-red-400 transition-colors">&larr; Go home</a>
		</div>

	</div>

</body>
</html>