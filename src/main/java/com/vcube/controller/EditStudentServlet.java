package com.vcube.controller;

import jakarta.servlet.*;

import jakarta.servlet.annotation.WebServlet;

import jakarta.servlet.http.*;

import java.io.IOException;

import com.vcube.model.*;

import com.vcube.dao.*;

@WebServlet("/EditStudentServlet")

public class EditStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest r, HttpServletResponse s)

            throws ServletException, IOException {

        try {

            Student st = new Student();

            st.setUsername(r.getParameter("username"));

            st.setFirstname(r.getParameter("firstname"));

            st.setLastname(r.getParameter("lastname"));

            st.setMobile(r.getParameter("mobile"));

            st.setEmail(r.getParameter("email"));

            StudentDAO.update(st);

            HttpSession session = r.getSession(false);

            if (session.getAttribute("student") != null) {

                session.setAttribute("student", st);

                s.sendRedirect("home.jsp");

            } else {

                s.sendRedirect("adminHome.jsp");

            }

            

        } catch (Exception e) {

            e.printStackTrace();

        }

    }

}