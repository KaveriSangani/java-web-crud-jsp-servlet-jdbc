<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Clean professional font -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

<style>
	body {
		font-family: 'Roboto', sans-serif;
		background: #f8fafc;
		min-height: 100vh;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.card {
		border: 1px solid #e5e7eb;
		border-radius: 8px;
	}

	.card-header {
		background: #ffffff;
		border-bottom: 1px solid #e5e7eb;
		text-align: center;
		padding: 1.2rem;
	}

	.card-header h5 {
		margin-bottom: 0;
		font-weight: 500;
	}

	.card-body {
		padding: 1.5rem;
	}

	.form-label {
		font-size: 0.75rem;
		color: #6b7280;
		margin-bottom: 4px;
	}

	.form-control {
		font-size: 0.85rem;
		border-radius: 6px;
		padding: 8px 10px;
	}

	.btn-primary {
		background: #2563eb;
		border: none;
		border-radius: 6px;
		font-size: 0.85rem;
		padding: 10px;
	}

	.btn-primary:hover {
		background: #1d4ed8;
	}

	.login-text {
		font-size: 0.75rem;
		color: #6b7280;
	}

	a {
		text-decoration: none;
		font-weight: 500;
	}
</style>

</head>

<body>

	<div class="col-md-4">

		<div class="card shadow-sm">

			<div class="card-header">
				<h5>Create Account</h5>
			</div>

			<div class="card-body">

				<form action="RegisterServlet" method="post">

					<div class="mb-3">
						<label class="form-label">Username</label>
						<input type="text" name="username" class="form-control" required>
					</div>

					<div class="row">
						<div class="col-md-6 mb-3">
							<label class="form-label">First Name</label>
							<input type="text" name="firstname" class="form-control" required>
						</div>
						<div class="col-md-6 mb-3">
							<label class="form-label">Last Name</label>
							<input type="text" name="lastname" class="form-control" required>
						</div>
					</div>

					<div class="mb-3">
						<label class="form-label">Mobile</label>
						<input type="text" name="mobile" class="form-control" required>
					</div>

					<div class="mb-3">
						<label class="form-label">Email</label>
						<input type="email" name="email" class="form-control" required>
					</div>

					<div class="mb-4">
						<label class="form-label">Password</label>
						<input type="password" name="password" class="form-control" required>
					</div>

					<div class="d-grid">
						<button type="submit" class="btn btn-primary">
							Register
						</button>
					</div>

				</form>

				<div class="text-center mt-3 login-text">
					Already have an account?
					<a href="login.jsp">Login</a>
				</div>

			</div>
		</div>

	</div>

</body>
</html>
