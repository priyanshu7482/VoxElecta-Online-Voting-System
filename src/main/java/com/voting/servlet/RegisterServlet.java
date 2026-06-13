package com.voting.servlet;

import com.voting.service.VotingService;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;


public class RegisterServlet extends HttpServlet {

    private VotingService service = new VotingService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/register.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String name     = req.getParameter("name");
        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        String result = service.registerVoter(name, email, password);

        if ("success".equals(result)) {
            res.sendRedirect(req.getContextPath() + "/login?msg=registered");
        } else {
            req.setAttribute("error", result);
            req.getRequestDispatcher("/jsp/register.jsp").forward(req, res);
        }
    }
}