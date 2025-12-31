package com.vcube.controller;

import jakarta.servlet.*;

import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/LogoutServlet")

public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest r, HttpServletResponse s)

            throws ServletException, IOException {

        HttpSession session = r.getSession(false);

        if (session != null) {

            session.invalidate();

        }

        s.sendRedirect("login.jsp");

    }

}