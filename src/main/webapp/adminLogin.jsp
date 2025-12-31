<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<!-- Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

<style>
	body {
		font-family: 'Roboto', sans-serif;
		background: linear-gradient(135deg, #107eea, #76ba2);
		min-height: 100vh;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.login-box {
		background: #ffffff;
		padding: 30px;
		border-radius: 10px;
		width: 320px;
		box-shadow: 0 10px 25px rgba(0,0,0,0.15);
	}

	.login-box h5 {
		text-align: center;
		margin-bottom: 20px;
		font-weight: 500;
		color: #333;
	}

	input {
		width: 100%;
		padding: 10px;
		margin-bottom: 15px;
		border-radius: 6px;
		border: 1px solid #ccc;
		font-size: 0.9rem;
	}

	input:focus {
		outline: none;
		border-color: #667eea;
		box-shadow: 0 0 0 0.15rem rgba(102,126,234,.25);
	}

	button {
		width: 100%;
		padding: 10px;
		border: none;
		border-radius: 6px;
		background: linear-gradient(to right, #667eea, #764ba2);
		color: #fff;
		font-size: 0.9rem;
		font-weight: 500;
	}

	button:hover {
		opacity: 0.95;
	}
</style>

</head>
<body>

	<div class="login-box">

		<h5>Admin Login</h5>

		<form action="AdminLoginServlet" method="post">

			<input name="username" placeholder="Username">
			<input type="password" name="password" placeholder="Password">

			<button>Admin Login</button>

		</form>

	</div>

</body>
</html>
