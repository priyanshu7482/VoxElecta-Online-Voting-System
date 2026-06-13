<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.voting.model.Candidate" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Results - Voting System</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

    <!-- Navbar -->
    <nav class="bg-blue-900 text-white px-6 py-4 flex justify-between items-center shadow-lg">
        <div class="flex items-center gap-3">
            <span class="text-2xl">🗳️</span>
            <span class="text-xl font-bold">Online Voting System</span>
        </div>
        <div class="flex gap-3">
            <a href="${pageContext.request.contextPath}/"
               class="text-blue-200 hover:text-white text-sm transition">🏠 Home</a>
            <a href="${pageContext.request.contextPath}/jsp/vote.jsp"
               class="text-blue-200 hover:text-white text-sm transition">🗳️ Vote</a>
        </div>
    </nav>

    <div class="max-w-3xl mx-auto px-4 py-10">

        <!-- Title -->
        <div class="text-center mb-10">
            <div class="text-5xl mb-3">📊</div>
            <h2 class="text-3xl font-bold text-blue-900">Election Results</h2>
            <p class="text-gray-500 mt-1">Live vote count</p>
        </div>

        <%
            List<Candidate> results = (List<Candidate>) request.getAttribute("results");
            int totalVotes = 0;
            if (results != null) {
                for (Candidate c : results) totalVotes += c.getVoteCount();
            }

            // Winner is first (sorted by VotingService)
            Candidate winner = (results != null && !results.isEmpty()) ? results.get(0) : null;
        %>

        <!-- Winner Card -->
        <% if (winner != null && winner.getVoteCount() > 0) { %>
        <div class="bg-gradient-to-r from-yellow-400 to-orange-400 rounded-2xl p-6 text-center text-white shadow-xl mb-8">
            <div class="text-4xl mb-2">🏆</div>
            <h3 class="text-2xl font-bold"><%= winner.getName() %></h3>
            <p class="text-yellow-100"><%= winner.getParty() %></p>
            <p class="text-3xl font-bold mt-2"><%= winner.getVoteCount() %> votes</p>
        </div>
        <% } %>

        <!-- All Candidates Results -->
        <div class="space-y-4">
            <%
                if (results != null) {
                    int rank = 1;
                    for (Candidate c : results) {
                        int pct = (totalVotes > 0) ? (int)((c.getVoteCount() * 100.0) / totalVotes) : 0;
                        String barColor = (rank == 1) ? "bg-blue-600" : (rank == 2) ? "bg-indigo-400" : "bg-gray-400";
            %>
            <div class="bg-white rounded-xl p-5 shadow flex items-center gap-5">
                <div class="text-2xl font-bold text-gray-300 w-8 text-center">#<%= rank %></div>
                <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center text-2xl flex-shrink-0">👤</div>
                <div class="flex-1">
                    <div class="flex justify-between items-center mb-1">
                        <div>
                            <span class="font-bold text-gray-800"><%= c.getName() %></span>
                            <span class="ml-2 text-xs bg-blue-100 text-blue-700 px-2 py-0.5 rounded-full"><%= c.getParty() %></span>
                        </div>
                        <span class="font-bold text-blue-800"><%= c.getVoteCount() %> votes (<%= pct %>%)</span>
                    </div>
                    <!-- Progress Bar -->
                    <div class="w-full bg-gray-200 rounded-full h-3">
                        <div class="<%= barColor %> h-3 rounded-full transition-all" style="width: <%= pct %>%"></div>
                    </div>
                </div>
            </div>
            <%
                        rank++;
                    }
                }
            %>
        </div>

        <!-- Total Votes -->
        <div class="text-center mt-8 text-gray-500 text-sm">
            Total Votes Cast: <strong class="text-blue-800"><%= totalVotes %></strong>
        </div>

        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/"
               class="inline-block bg-blue-700 hover:bg-blue-800 text-white font-semibold px-8 py-2 rounded-full transition text-sm">
                ← Back to Home
            </a>
        </div>
    </div>

</body>
</html>
