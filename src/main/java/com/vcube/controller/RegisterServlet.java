//package com.vcube.controller;
//
//import jakarta.servlet.*;
//
//import jakarta.servlet.annotation.WebServlet;
//
//import jakarta.servlet.http.*;
//
//import java.io.*;
//
//import com.vcube.model.*;
//
//import com.vcube.dao.*;
//
//@WebServlet("/RegisterServlet")
//
//public class RegisterServlet extends HttpServlet {
//
//    protected void doPost(HttpServletRequest r, HttpServletResponse s)
//
//    throws ServletException, IOException {
//
//        try {
//
//            Student st = new Student();
//
//            st.setUsername(r.getParameter("username"));
//            st.setPassword(r.getParameter("password"));
//            st.setFirstname(r.getParameter("firstname"));
//            st.setLastname(r.getParameter("lastname"));
//            st.setMobile(r.getParameter("mobile"));
//            st.setEmail(r.getParameter("email"));
//
//            StudentDAO.save(st);
//            s.sendRedirect("login.jsp");
//
//        } catch(Exception e) {
//
//            e.printStackTrace();
//
//        }
//
//    }
//
//}
















