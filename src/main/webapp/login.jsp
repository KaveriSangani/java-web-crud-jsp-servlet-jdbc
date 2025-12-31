<%@ page language="java" contentType="text/html; charset=UTF-8"

    pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html>

<head>

    <title>Student Login</title>

    <!-- Bootstrap CSS -->

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <script>

        function validateLogin() {

            let user = document.f.username.value.trim();

            let pass = document.f.password.value.trim();

            if (user === "") {

                alert("Username is required");

                return false;

            }

            if (pass === "") {

                alert("Password is required");

                return false;

            }

            if (pass.length < 5) {

                alert("Password must be at least 5 characters");

                return false;

            }

            return true;

        }

    </script>

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-4">

            <div class="card shadow">

                <div class="card-header text-center bg-primary text-white">

                    <h4>Student Login</h4>

                </div>

                <div class="card-body">

                    <form name="f" action="LoginServlet" method="post" onsubmit="return validateLogin()">

                        <div class="mb-3">

                            <label>Username</label>

                            <input type="text" name="username" class="form-control" placeholder="Enter username" required>

                        </div>

                        <div class="mb-3">

                            <label>Password</label>

                            <input type="password" name="password" class="form-control" placeholder="Enter password" required>

                        </div>

                        <button class="btn btn-success w-100">Login</button>

                    </form>

                </div>

                <div class="card-footer text-center">

                    <a href="register.jsp">New User? Register</a>Example

                    <a href="adminLogin.jsp">Admin Login</a>

                </div>

            </div>

        </div>

    </div>

</div>

</body>

</html>