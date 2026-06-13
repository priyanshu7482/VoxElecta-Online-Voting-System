<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.voting.model.Voter" %>
<%@ page import="com.voting.model.Candidate" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vote - Voting System</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

    <%
        Voter voter = (Voter) session.getAttribute("voter");
        if (voter == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
    %>

    <!-- Navbar -->
    <nav class="bg-blue-900 text-white px-6 py-4 flex justify-between items-center shadow-lg">
        <div class="flex items-center gap-3">
            <span class="text-2xl">🗳️</span>
            <span class="text-xl font-bold">Online Voting System</span>
        </div>
        <div class="flex items-center gap-4">
            <span class="text-blue-200 text-sm">Welcome, <strong class="text-white"><%= voter.getName() %></strong></span>
            <a href="${pageContext.request.contextPath}/logout"
               class="bg-red-500 hover:bg-red-600 text-white text-sm font-semibold px-4 py-2 rounded-lg transition">
                Logout
            </a>
        </div>
    </nav>

    <div class="max-w-4xl mx-auto px-4 py-10">

        <!-- Already Voted Banner -->
        <% if (voter.isHasVoted()) { %>
        <div class="bg-green-100 border border-green-400 text-green-800 rounded-xl px-6 py-5 mb-8 text-center shadow">
            <div class="text-4xl mb-2">✅</div>
            <h3 class="text-xl font-bold">Aapka vote record ho gaya hai!</h3>
            <p class="text-sm mt-1">Aap sirf ek baar vote kar sakte hain.</p>
            <a href="${pageContext.request.contextPath}/results"
               class="inline-block mt-4 bg-green-600 hover:bg-green-700 text-white font-semibold px-6 py-2 rounded-lg transition">
                📊 Results Dekho
            </a>
        </div>
        <% } %>

        <!-- Page Title -->
        <div class="text-center mb-8">
            <h2 class="text-3xl font-bold text-blue-900">Cast Your Vote</h2>
            <p class="text-gray-500 mt-1">Apna pasandida candidate chuniye</p>
        </div>

        <!-- Error -->
        <% if (request.getAttribute("error") != null) { %>
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg mb-6 text-sm text-center">
            ⚠️ <%= request.getAttribute("error") %>
        </div>
        <% } %>

        <!-- Candidate Cards -->
        <% if (!voter.isHasVoted()) { %>
        <form action="${pageContext.request.contextPath}/vote" method="post">
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
                <%
                    List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
                    if (candidates != null) {
                        String[] colors = {"blue", "green", "purple", "orange", "red", "indigo"};
                        int i = 0;
                        for (Candidate c : candidates) {
                            String color = colors[i % colors.length];
                            i++;
                %>
                <label class="cursor-pointer">
                    <input type="radio" name="candidateId" value="<%= c.getCandidateId() %>" class="hidden peer" required/>
                    <div class="border-2 border-gray-200 peer-checked:border-blue-600 peer-checked:bg-blue-50
                                rounded-2xl p-6 text-center hover:shadow-lg transition-all hover:border-blue-400 bg-white">
                        <div class="w-16 h-16 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-4 text-3xl">
                            👤
                        </div>
                        <h3 class="text-lg font-bold text-gray-800"><%= c.getName() %></h3>
                        <span class="inline-block mt-2 bg-blue-100 text-blue-800 text-xs font-semibold px-3 py-1 rounded-full">
                            <%= c.getParty() %>
                        </span>
                        <div class="mt-4 text-blue-600 font-semibold text-sm peer-checked:block hidden">
                            ✔ Selected
                        </div>
                    </div>
                </label>
                <%      }
                    }
                %>
            </div>

            <div class="text-center">
                <button type="submit"
                    class="bg-blue-700 hover:bg-blue-800 text-white font-bold py-3 px-12 rounded-full text-lg transition shadow-lg">
                    🗳️ Submit Vote
                </button>
            </div>
        </form>
        <% } %>

        <div class="text-center mt-8">
            <a href="${pageContext.request.contextPath}/results" class="text-blue-600 hover:underline text-sm">
                📊 View Current Results
            </a>
        </div>
    </div>

</body>
</html>
