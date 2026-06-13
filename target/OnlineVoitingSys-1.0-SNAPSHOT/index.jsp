<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Voting System</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-br from-blue-900 via-blue-800 to-indigo-900 min-h-screen flex items-center justify-center">

    <div class="text-center text-white px-6">
        <!-- Logo -->
        <div class="mb-8">
            <div class="w-24 h-24 bg-white rounded-full flex items-center justify-center mx-auto mb-4 shadow-2xl">
                <span class="text-5xl">&#128499;</span>
            </div>
            <h1 class="text-5xl font-bold mb-2">Online Voting System</h1>
            <p class="text-blue-200 text-xl">Secure &bull; Fair &bull; Transparent</p>
        </div>

        <!-- Buttons -->
        <div class="flex flex-col sm:flex-row gap-4 justify-center mt-10">
            <a href="jsp/login.jsp"
               class="bg-white text-blue-900 font-bold py-3 px-10 rounded-full text-lg hover:bg-blue-100 transition shadow-lg">
                Login to Vote
            </a>
            <a href="jsp/register.jsp"
               class="bg-transparent border-2 border-white text-white font-bold py-3 px-10 rounded-full text-lg hover:bg-white hover:text-blue-900 transition shadow-lg">
                Register
            </a>
            <a href="jsp/results.jsp"
               class="bg-yellow-400 text-blue-900 font-bold py-3 px-10 rounded-full text-lg hover:bg-yellow-300 transition shadow-lg">
                View Results
            </a>
        </div>

        <!-- Admin Link -->
        <div class="mt-8">
            <a href="jsp/admin.jsp " class="text-blue-300 underline hover:text-white text-sm">
                Admin Panel
            </a>
        </div>
    </div>

</body>
</html>
