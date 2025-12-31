<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.vcube.model.Student,com.vcube.dao.StudentDAO" %>

<%
    Student st = null;

    // Student self-edit
    if (session.getAttribute("student") != null) {
        st = (Student) session.getAttribute("student");
    }
    // Admin editing student
    else if (session.getAttribute("admin") != null 
            && request.getParameter("u") != null) {
        st = StudentDAO.getByUsername(request.getParameter("u"));
    }

    if (st == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Roboto', sans-serif;
        background: linear-gradient(to right, #dbeafe, #e0e7ff);
        min-height: 100vh;
    }

    .card {
        border: none;
        border-radius: 12px;
    }

    .card-header {
        background: linear-gradient(to right, #fde68a, #facc15);
        border-radius: 12px 12px 0 0;
    }

    .card-header h4 {
        margin: 0;
        font-weight: 500;
    }

    label {
        font-size: 0.85rem;
        color: #374151;
        margin-bottom: 4px;
    }

    .form-control {
        border-radius: 8px;
        font-size: 0.9rem;
    }

    .btn-success {
        border-radius: 8px;
        font-size: 0.95rem;
        padding: 10px;
    }

    .card-footer a {
        text-decoration: none;
        font-weight: 500;
        color: #2563eb;
    }

    .card-footer a:hover {
        text-decoration: underline;
    }
</style>

</head>

<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-lg">
                <div class="card-header text-center">
                    <h4>Edit Student Profile</h4>
                </div>

                <div class="card-body p-4">
                    <form action="EditStudentServlet" method="post">

                        <input type="hidden" name="username" value="<%= st.getUsername() %>">

                        <div class="mb-3">
                            <label>First Name</label>
                            <input class="form-control" name="firstname"
                                   value="<%= st.getFirstname() %>" required>
                        </div>

                        <div class="mb-3">
                            <label>Last Name</label>
                            <input class="form-control" name="lastname"
                                   value="<%= st.getLastname() %>" required>
                        </div>

                        <div class="mb-3">
                            <label>Mobile</label>
                            <input class="form-control" name="mobile"
                                   value="<%= st.getMobile() %>" required>
                        </div>

                        <div class="mb-3">
                            <label>Email</label>
                            <input type="email" class="form-control" name="email"
                                   value="<%= st.getEmail() %>" required>
                        </div>

                        <button class="btn btn-success w-100">Update</button>
                    </form>
                </div>

                <div class="card-footer text-center bg-white">
                    <a href="home.jsp">Back</a>
                </div>

            </div>

        </div>
    </div>
</div>

</body>
</html>
