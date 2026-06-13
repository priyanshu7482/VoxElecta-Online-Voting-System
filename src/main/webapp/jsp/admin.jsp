<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.voting.model.Candidate" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - Voting System</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

    <!-- Navbar -->
    <nav class="bg-gray-900 text-white px-6 py-4 flex justify-between items-center shadow-lg">
        <div class="flex items-center gap-3">
            <span class="text-2xl">⚙️</span>
            <span class="text-xl font-bold">Admin Panel</span>
        </div>
        <a href="${pageContext.request.contextPath}/"
           class="text-gray-300 hover:text-white text-sm transition">← Back to Site</a>
    </nav>

    <div class="max-w-4xl mx-auto px-4 py-10">

        <!-- Title -->
        <div class="mb-8">
            <h2 class="text-2xl font-bold text-gray-800">Manage Candidates</h2>
            <p class="text-gray-500 text-sm mt-1">Add or remove election candidates</p>
        </div>

        <!-- Success/Error Messages -->
        <% if (request.getAttribute("success") != null) { %>
        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded-lg mb-6 text-sm">
            ✅ <%= request.getAttribute("success") %>
        </div>
        <% } %>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">

            <!-- Add Candidate Form -->
            <div class="lg:col-span-1">
                <div class="bg-white rounded-2xl shadow p-6">
                    <h3 class="text-lg font-bold text-gray-800 mb-5">➕ Add New Candidate</h3>
                    <form action="${pageContext.request.contextPath}/admin" method="post" class="space-y-4">
                        <input type="hidden" name="action" value="add"/>

                        <div>
                            <label class="block text-sm font-semibold text-gray-600 mb-1">Candidate Name</label>
                            <input type="text" name="name" required placeholder="Full name"
                                class="w-full border border-gray-300 rounded-lg px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>

                        <div>
                            <label class="block text-sm font-semibold text-gray-600 mb-1">Party Name</label>
                            <input type="text" name="party" required placeholder="Party name"
                                class="w-full border border-gray-300 rounded-lg px-4 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>

                        <button type="submit"
                            class="w-full bg-blue-700 hover:bg-blue-800 text-white font-bold py-2.5 rounded-lg text-sm transition">
                            Add Candidate
                        </button>
                    </form>
                </div>
            </div>

            <!-- Candidates List -->
            <div class="lg:col-span-2">
                <div class="bg-white rounded-2xl shadow p-6">
                    <h3 class="text-lg font-bold text-gray-800 mb-5">📋 All Candidates</h3>

                    <%
                        List<Candidate> candidates = (List<Candidate>) request.getAttribute("candidates");
                        if (candidates == null || candidates.isEmpty()) {
                    %>
                    <div class="text-center text-gray-400 py-10">
                        <div class="text-4xl mb-2">👤</div>
                        <p>No candidates added yet.</p>
                    </div>
                    <%  } else {  %>
                    <div class="space-y-3">
                        <% for (Candidate c : candidates) { %>
                        <div class="flex items-center justify-between bg-gray-50 rounded-xl px-4 py-3 border border-gray-200">
                            <div class="flex items-center gap-3">
                                <div class="w-10 h-10 bg-blue-100 rounded-full flex items-center justify-center text-xl">👤</div>
                                <div>
                                    <p class="font-semibold text-gray-800"><%= c.getName() %></p>
                                    <span class="text-xs bg-blue-100 text-blue-700 px-2 py-0.5 rounded-full"><%= c.getParty() %></span>
                                </div>
                            </div>
                            <div class="flex items-center gap-3">
                                <span class="text-sm text-gray-500 font-medium"><%= c.getVoteCount() %> votes</span>
                                <form action="${pageContext.request.contextPath}/admin" method="post"
                                      onsubmit="return confirm('Are you sure you want to delete this candidate?')">
                                    <input type="hidden" name="action" value="delete"/>
                                    <input type="hidden" name="candidateId" value="<%= c.getCandidateId() %>"/>
                                    <button type="submit"
                                        class="bg-red-100 hover:bg-red-200 text-red-600 font-semibold text-xs px-3 py-1.5 rounded-lg transition">
                                        Delete
                                    </button>
                                </form>
                            </div>
                        </div>
                        <% } %>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>

        <!-- Quick Links -->
        <div class="flex gap-4 mt-8 justify-center flex-wrap">
            <a href="${pageContext.request.contextPath}/jsp/results.jsp"
               class="bg-indigo-600 hover:bg-indigo-700 text-white text-sm font-semibold px-6 py-2.5 rounded-full transition">
                📊 View Results
            </a>
            <a href="${pageContext.request.contextPath}/"
               class="bg-gray-600 hover:bg-gray-700 text-white text-sm font-semibold px-6 py-2.5 rounded-full transition">
                🏠 Home
            </a>
        </div>
    </div>

</body>
</html>
