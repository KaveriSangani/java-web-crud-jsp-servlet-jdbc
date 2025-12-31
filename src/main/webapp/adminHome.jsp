<%@ page language="java" contentType="text/html; charset=UTF-8"
		pageEncoding="UTF-8"%>

<%@ page
		import="java.util.*,com.vcube.dao.StudentDAO,com.vcube.model.Student"%>

<%
List<Student> list = StudentDAO.getAll();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>

<!-- Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

<style>
	body {
		font-family: 'Roboto', sans-serif;
		background: #f8fafc;
		padding: 30px;
	}

	.header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		margin-bottom: 20px;
	}

	.table-container {
		background: #ffffff;
		padding: 20px;
		border-radius: 10px;
		box-shadow: 0 8px 20px rgba(0,0,0,0.08);
	}

	table {
		width: 100%;
	}

	th {
		
		background: linear-gradient(to right, #eaf4ff, #f3e8ff);		
		color: white;
		font-size: 0.85rem;
		text-align: center;
	}

	td {
		font-size: 0.85rem;
		text-align: center;
		vertical-align: middle;
	}

	a.action-link {
		padding: 4px 10px;
		border-radius: 4px;
		font-size: 0.8rem;
		text-decoration: none;
		color: white;
	}

	a.edit {
		background: #22c55e;
	}

	a.delete {
		background: #ef4444;
	}

	a.logout {
		background: #0d6efd;
		color: white;
		padding: 8px 14px;
		border-radius: 6px;
		text-decoration: none;
		font-size: 0.85rem;
	}
</style>

</head>
<body>

	<div class="header">
		<h5 class="fw-semibold">Student Details</h5>
		<a href="LogoutServlet" class="logout">Logout</a>
	</div>

	<div class="table-container">

		<table class="table table-bordered table-hover">
			<tr>
				<th>User</th>
				<th>Name</th>
				<th>Last Name</th>
				<th>Mobile</th>
				<th>Email</th>
				<th>Edit</th>
				<th>Delete</th>
			</tr>

			<%
			for (Student s : list) {
			%>
			<tr>
				<td><%=s.getUsername()%></td>
				<td><%=s.getFirstname()%></td>
				<td><%=s.getLastname()%></td>
				<td><%=s.getMobile()%></td>
				<td><%=s.getEmail()%></td>
				<td>
					<a class="action-link edit"
					   href="editStudent.jsp?u=<%=s.getUsername()%>">Edit</a>
				</td>
				<td>
					<a class="action-link delete"
					   href="DeleteStudentServlet?u=<%=s.getUsername()%>"
					   onclick="return confirm('Are you sure you want to delete?')">
					   Delete
					</a>
				</td>
			</tr>
			<%
			}
			%>

		</table>

	</div>

</body>
</html>
