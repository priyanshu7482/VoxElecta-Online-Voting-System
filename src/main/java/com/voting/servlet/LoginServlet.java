package com.voting.servlet;

import com.voting.model.Voter;
import com.voting.service.VotingService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    private VotingService service = new VotingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        Voter voter = service.loginVoter(email, password);

        if (voter != null) {
            HttpSession session = req.getSession();
            session.setAttribute("voter", voter);
            res.sendRedirect(req.getContextPath() + "/vote");
        } else {
            req.setAttribute("error", "Invalid email or password!");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
        }
    }
}