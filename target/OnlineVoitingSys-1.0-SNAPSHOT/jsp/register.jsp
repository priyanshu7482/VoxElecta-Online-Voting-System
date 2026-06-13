<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Voting System</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-br from-blue-900 via-blue-800 to-indigo-900 min-h-screen flex items-center justify-center px-4">

    <div class="bg-white rounded-2xl shadow-2xl w-full max-w-md p-8">

        <!-- Header -->
        <div class="text-center mb-8">
            <div class="text-5xl mb-3">📝</div>
            <h2 class="text-3xl font-bold text-blue-900">Voter Registration</h2>
            <p class="text-gray-500 mt-1">Create your account to vote</p>
        </div>

        <!-- Error Message -->
        <% if (request.getAttribute("error") != null) { %>
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg mb-5 text-sm">
            ⚠️ <%= request.getAttribute("error") %>
        </div>
        <% } %>

        <!-- Form -->
        <form action="${pageContext.request.contextPath}/register" method="post" class="space-y-5">

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">Full Name</label>
                <input type="text" name="name" required placeholder="Enter your full name"
                    class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-500 transition"/>
            </div>

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">Email Address</label>
                <input type="email" name="email" required placeholder="Enter your email"
                    class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-500 transition"/>
            </div>

            <div>
                <label class="block text-sm font-semibold text-gray-700 mb-1">Password</label>
                <input type="password" name="password" required placeholder="Create a password"
                    class="w-full border border-gray-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-500 transition"/>
            </div>

            <button type="submit"
                class="w-full bg-blue-700 hover:bg-blue-800 text-white font-bold py-3 rounded-lg text-lg transition shadow">
                Register Now →
            </button>
        </form>

        <p class="text-center text-gray-500 mt-6 text-sm">
            Already registered?
            <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="text-blue-700 font-semibold hover:underline">Login here</a>
        </p>

        <div class="text-center mt-3">
            <a href="${pageContext.request.contextPath}/" class="text-gray-400 hover:text-gray-600 text-sm">← Back to Home</a>
        </div>
    </div>

</body>
</html>
