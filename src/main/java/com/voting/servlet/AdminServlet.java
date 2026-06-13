package com.voting.servlet;

import com.voting.service.VotingService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminServlet extends HttpServlet {

    private VotingService service = new VotingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("candidates", service.getAllCandidates());
        req.getRequestDispatcher("/jsp/admin.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            String name  = req.getParameter("name");
            String party = req.getParameter("party");
            service.addCandidate(name, party);
            req.setAttribute("success", "Candidate added successfully!");
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("candidateId"));
            service.deleteCandidate(id);
            req.setAttribute("success", "Candidate deleted!");
        }

        req.setAttribute("candidates", service.getAllCandidates());
        req.getRequestDispatcher("/jsp/admin.jsp").forward(req, res);
    }
}