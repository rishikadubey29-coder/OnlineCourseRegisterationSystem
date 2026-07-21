<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.onlinecourse.DBConnection" %>

<%
if(session.getAttribute("studentName")==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>All Enrollments</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f4f7fc;
}

.card{
    border:none;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,.1);
}

.table th{
    background:#0d6efd;
    color:white;
}

</style>

</head>

<body>

<nav class="navbar navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand" href="dashboard.jsp">

<i class="fa-solid fa-graduation-cap"></i>

Online Course Registration

</a>

<a href="dashboard.jsp" class="btn btn-light">

Dashboard

</a>

</div>

</nav>

<div class="container mt-5">

<div class="card p-4">

<h2 class="text-center text-primary mb-4">

<i class="fa-solid fa-users"></i>

All Student Enrollments

</h2>

<table class="table table-bordered table-hover">

<thead>

<tr>

<th>ID</th>
<th>Student Email</th>
<th>Course Name</th>
<th>Enrollment Date</th>
<th>Status</th>

</tr>

</thead>

<tbody>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

con=DBConnection.getConnection();

String sql="SELECT * FROM course_enrollment ORDER BY enrollment_date DESC";

ps=con.prepareStatement(sql);

rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("student_email")%></td>

<td><%=rs.getString("course_name")%></td>

<td><%=rs.getTimestamp("enrollment_date")%></td>

<td>

<span class="badge bg-success">

Active

</span>

</td>

</tr>

<%

}

}catch(Exception e){

%>

<tr>

<td colspan="5" class="text-danger text-center">

<%=e.getMessage()%>

</td>

</tr>

<%

}

finally{

try{

if(rs!=null) rs.close();
if(ps!=null) ps.close();
if(con!=null) con.close();

}catch(Exception e){}

}

%>

</tbody>

</table>

<div class="text-center mt-4">

<a href="dashboard.jsp"
class="btn btn-primary">

<i class="fa-solid fa-house"></i>

Back To Dashboard

</a>

</div>

</div>

</div>

</body>
</html>