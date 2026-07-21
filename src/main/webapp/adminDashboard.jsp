<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.onlinecourse.DBConnection" %>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

int totalStudents=0;
int totalCourses=0;
int totalAdmins=0;

Connection con=null;

try{

con=DBConnection.getConnection();

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("SELECT COUNT(*) FROM students");

if(rs.next())
    totalStudents=rs.getInt(1);

rs=st.executeQuery("SELECT COUNT(DISTINCT course) FROM students");

if(rs.next())
    totalCourses=rs.getInt(1);

rs=st.executeQuery("SELECT COUNT(*) FROM admin");

if(rs.next())
    totalAdmins=rs.getInt(1);

}catch(Exception e){
e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
background:#eef2f7;
overflow-x:hidden;
}

.sidebar{
position:fixed;
left:0;
top:0;
width:250px;
height:100vh;
background:#212529;
padding-top:20px;
}

.sidebar h3{
color:white;
text-align:center;
margin-bottom:30px;
}

.sidebar a{
display:block;
color:white;
padding:15px 25px;
text-decoration:none;
transition:.3s;
}

.sidebar a:hover{
background:#0d6efd;
padding-left:35px;
}

.main{
margin-left:250px;
}

.navbar{
box-shadow:0 3px 10px rgba(0,0,0,.2);
}

.card{
border:none;
border-radius:15px;
transition:.3s;
}

.card:hover{
transform:translateY(-5px);
box-shadow:0 10px 20px rgba(0,0,0,.3);
}

.footer{
margin-top:60px;
padding:20px;
background:#212529;
color:white;
text-align:center;
}

</style>

</head>

<body>

<div class="sidebar">

<h3>

<i class="fa-solid fa-user-shield"></i>

ADMIN

</h3>

<a href="adminDashboard.jsp">

<i class="fa-solid fa-house"></i>

Dashboard

</a>

<a href="viewStudents.jsp">

<i class="fa-solid fa-users"></i>

Students

</a>

<a href="#">

<i class="fa-solid fa-book"></i>

Courses

</a>

<a href="#">

<i class="fa-solid fa-chart-line"></i>

Reports

</a>

<a href="#">

<i class="fa-solid fa-gear"></i>

Settings

</a>

<a href="LogoutServlet">

<i class="fa-solid fa-right-from-bracket"></i>

Logout

</a>

</div>

<div class="main">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container-fluid">

<h3 class="text-white">

Online Course Registration System

</h3>

</div>

</nav>

<div class="container mt-4">

<h2>

Welcome, Admin 👋

</h2>

<p class="text-muted">

Manage your Online Course Registration System.

</p>

<div class="row mt-4">

<div class="col-md-4">

<div class="card bg-primary text-white">

<div class="card-body text-center">

<i class="fa-solid fa-users fa-3x"></i>

<h1><%=totalStudents%></h1>

<h5>Total Students</h5>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card bg-success text-white">

<div class="card-body text-center">

<i class="fa-solid fa-book fa-3x"></i>

<h1><%=totalCourses%></h1>

<h5>Courses</h5>

</div>

</div>

</div>

<div class="col-md-4">

<div class="card bg-warning text-white">

<div class="card-body text-center">

<i class="fa-solid fa-user-shield fa-3x"></i>

<h1><%=totalAdmins%></h1>

<h5>Admins</h5>

</div>

</div>

</div>

</div>

<div class="mt-5">

<a href="viewStudents.jsp"
class="btn btn-primary btn-lg">

<i class="fa-solid fa-users"></i>

Manage Students

</a>

</div>

</div>

<div class="footer">

<p>Developed by <strong>Rishika Dubey</strong></p>

<p>BE Computer Engineering | Mumbai University</p>

<p>© 2026 Online Course Registration System</p>

</div>

</div>

</body>
</html>