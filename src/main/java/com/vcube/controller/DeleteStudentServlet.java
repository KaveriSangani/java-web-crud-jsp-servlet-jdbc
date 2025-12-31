package com.vcube.controller;

import jakarta.servlet.*;

import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.*;

import com.vcube.dao.*;

@WebServlet("/DeleteStudentServlet")

public class DeleteStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest r, HttpServletResponse s)

    throws ServletException, java.io.IOException {

        try {

            StudentDAO.delete(r.getParameter("u"));

            s.sendRedirect("adminHome.jsp");

        } catch(Exception e){}

    }

}