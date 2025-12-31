<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ page session="true"%>

	<%@ page import="com.vcube.model.Student"%>

	<%
	Student s = (Student) session.getAttribute("student");

	if (s == null)
		response.sendRedirect("login.jsp");
	%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<h3>
		Welcome
		<%=s.getFirstname()%></h3>

	<a href="editStudent.jsp">Edit Profile</a>

	<a href="editStudent.jsp">Edit Profile</a> |

	<a href="LogoutServlet">Logout</a>
</body>
</html>