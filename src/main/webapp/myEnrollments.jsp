<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.onlinecourse.DBConnection" %>

<%
    // Check whether student is logged in
    if (session.getAttribute("email") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String studentEmail = (String) session.getAttribute("email");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Enrollments</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body {
    background: #f4f7fc;
}

.card {
    border: none;
    border-radius: 15px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

.table th {
    background: #0d6efd;
    color: white;
}

</style>

</head>

<body>


<!-- Navigation Bar -->

<nav class="navbar navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand" href="dashboard.jsp">

<i class="fa-solid fa-graduation-cap"></i>

Online Course Registration

</a>

<a href="dashboard.jsp" class="btn btn-light">

Back Dashboard

</a>

</div>

</nav>


<!-- Main Content -->

<div class="container mt-5">

<div class="card p-4">

<h2 class="text-center text-primary mb-4">

<i class="fa-solid fa-book-open"></i>

My Enrolled Courses

</h2>


<table class="table table-bordered table-hover">

<thead>

<tr>

<th>ID</th>

<th>Course Name</th>
<th>Enrollment Date</th>
<th>Status</th>

</tr>

</thead>


<tbody>

<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {

    con = DBConnection.getConnection();

    String sql = "SELECT * FROM course_enrollment "
               + "WHERE student_email = ? "
               + "ORDER BY enrollment_date DESC";

    ps = con.prepareStatement(sql);

    ps.setString(1, studentEmail);

    rs = ps.executeQuery();

    boolean hasData = false;

    while (rs.next()) {

        hasData = true;

%>

<tr>

<td>
<%= rs.getInt("id") %>
</td>

<td><%= rs.getString("course_name") %></td>

<td><%= rs.getTimestamp("enrollment_date") %></td>

<td>
<span class="badge bg-success">
Active
</span>
</td>

</tr>

<%

    }

    if (!hasData) {

%>

<tr>

<td colspan="4"
    class="text-center text-danger">

You have not enrolled in any course yet.

</td>

</tr>

<%

    }

} catch (Exception e) {

%>

<tr>

<td colspan="4"
    class="text-center text-danger">

Error: <%= e.getMessage() %>

</td>

</tr>

<%

} finally {

    try {
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

}

%>

</tbody>

</table>

<div class="text-center mt-4">

<a href="courses.jsp" class="btn btn-primary">

<i class="fa-solid fa-book"></i>

Browse More Courses

</a>

<a href="dashboard.jsp" class="btn btn-success">

<i class="fa-solid fa-house"></i>

Dashboard

</a>

</div>
</div>

</div>


</body>

</html>