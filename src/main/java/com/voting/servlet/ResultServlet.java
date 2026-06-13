package com.voting.servlet;

import com.voting.service.VotingService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class ResultServlet extends HttpServlet {

    private VotingService service = new VotingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setAttribute("results", service.getResults());
        req.getRequestDispatcher("/jsp/results.jsp").forward(req, res);
    }
}