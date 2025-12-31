package com.vcube.controller;

import jakarta.servlet.*;

import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.*;

import com.vcube.dao.*;

@WebServlet("/AdminLoginServlet")

public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest r, HttpServletResponse s)

    throws ServletException, java.io.IOException {

        try {

            if(AdminDAO.login(

                r.getParameter("username"),

                r.getParameter("password"))){

                r.getSession().setAttribute("admin","yes");

                s.sendRedirect("adminHome.jsp");

            } else {

                s.sendRedirect("adminLogin.jsp");

            }

        } catch(Exception e){}

    }

}