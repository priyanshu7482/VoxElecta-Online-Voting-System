package com.voting.servlet;

import com.voting.model.Voter;
import com.voting.service.VotingService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class VoteServlet extends HttpServlet {

    private VotingService service = new VotingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        Voter voter = (Voter) req.getSession().getAttribute("voter");
        if (voter == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.setAttribute("candidates", service.getAllCandidates());
        req.getRequestDispatcher("/jsp/vote.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        Voter voter = (Voter) req.getSession().getAttribute("voter");
        if (voter == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        int candidateId = Integer.parseInt(req.getParameter("candidateId"));
        String result = service.castVote(voter.getVoterId(), candidateId);

        if ("success".equals(result)) {
            voter.setHasVoted(true);
            req.getSession().setAttribute("voter", voter);
            res.sendRedirect(req.getContextPath() + "/results");
        } else {
            req.setAttribute("error", result);
            req.setAttribute("candidates", service.getAllCandidates());
            req.getRequestDispatcher("/jsp/vote.jsp").forward(req, res);
        }
    }
}