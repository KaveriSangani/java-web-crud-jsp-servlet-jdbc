package com.vcube.controller;

import jakarta.servlet.*;

import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.*;

import java.io.*;

import com.vcube.model.*;

import com.vcube.dao.*;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest r, HttpServletResponse s)

    throws ServletException, IOException {

        try {

            Student st = StudentDAO.login(

                r.getParameter("username"),

                r.getParameter("password")

            );

            if(st != null){

                HttpSession session = r.getSession();

                session.setAttribute("student", st);

                s.sendRedirect("home.jsp");

            } else {

                s.sendRedirect("login.jsp");

            }

        } catch(Exception e){}

    }

}