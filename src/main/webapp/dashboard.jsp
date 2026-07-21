<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.onlinecourse.DBConnection" %>

<%
if(session.getAttribute("studentName") == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Online Course Registration Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f4f7fc;
}

.navbar{
    box-shadow:0 3px 8px rgba(0,0,0,.2);
}

.card{
    border:none;
    border-radius:15px;
    transition:.3s;
    cursor:pointer;
}

.card:hover{
    transform:translateY(-8px);
    box-shadow:0 10px 20px rgba(0,0,0,.2);
}

.welcome{
    background:#0d6efd;
    color:white;
    border-radius:15px;
    padding:30px;
}

.action-btn{
    width:100%;
    margin-top:15px;
}

footer{
    margin-top:60px;
    background:#212529;
    color:white;
    padding:20px;
    text-align:center;
}

</style>

</head>

<body>


<!-- ================= NAVIGATION BAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand" href="dashboard.jsp">

<i class="fa-solid fa-graduation-cap"></i>

Online Course Registration

</a>


<a href="LogoutServlet" class="btn btn-danger">

<i class="fa-solid fa-right-from-bracket"></i>

Logout

</a>

</div>

</nav>



<!-- ================= MAIN CONTAINER ================= -->

<div class="container mt-5">


<!-- ================= WELCOME SECTION ================= -->

<div class="welcome">

<h2>

Welcome,

<%=session.getAttribute("studentName")%>

🎉

</h2>


<p>

<strong>Email :</strong>

<%=session.getAttribute("email")%>

</p>


<p>

<strong>Course :</strong>

<%=session.getAttribute("course")%>

</p>

</div>



<%
int totalStudents = 0;
int totalCourses = 0;
int totalEnrollments = 0;

try{
    Connection con = DBConnection.getConnection();

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT COUNT(*) FROM students");
    if(rs.next()) totalStudents = rs.getInt(1);

    rs = st.executeQuery("SELECT COUNT(*) FROM courses");
    if(rs.next()) totalCourses = rs.getInt(1);

    rs = st.executeQuery("SELECT COUNT(*) FROM course_enrollment");
    if(rs.next()) totalEnrollments = rs.getInt(1);

    rs.close();
    st.close();
    con.close();

}catch(Exception e){
    e.printStackTrace();
}
%>

<div class="row mt-4">

<div class="col-md-4">

<div class="card text-center p-3 bg-primary text-white">

<h5>Total Students</h5>

<h2><%= totalStudents %></h2>

</div>

</div>

<div class="col-md-4">

<div class="card text-center p-3 bg-success text-white">

<h5>Total Courses</h5>

<h2><%= totalCourses %></h2>

</div>

</div>

<div class="col-md-4">

<div class="card text-center p-3 bg-danger text-white">

<h5>Total Enrollments</h5>

<h2><%= totalEnrollments %></h2>

</div>

</div>

</div>
<!-- ================= DASHBOARD CARDS ================= -->

<div class="row mt-4">


<!-- STUDENTS CARD -->

<div class="col-md-3 mb-4">

<a href="viewstudents.jsp"
   style="text-decoration:none;color:black;">

<div class="card text-center p-4">

<i class="fa-solid fa-users fa-3x text-primary"></i>

<h3 class="mt-3">

Students

</h3>

<p>

Manage Registered Students

</p>

</div>

</a>

</div>



<!-- COURSES CARD -->

<div class="col-md-3 mb-4">

<a href="courses.jsp"
   style="text-decoration:none;color:black;">

<div class="card text-center p-4">

<i class="fa-solid fa-book fa-3x text-success"></i>

<h3 class="mt-3">

Courses

</h3>

<p>

Available Professional Courses

</p>

</div>

</a>

</div>

<!-- MY PROFILE CARD -->

<div class="col-md-3 mb-4">

<a href="profile.jsp"
   style="text-decoration:none;color:black;">

<div class="card text-center p-4">

<i class="fa-solid fa-user fa-3x text-info"></i>

<h3 class="mt-3">

My Profile

</h3>

<p>

View & Update Profile

</p>

</div>

</a>

</div>

<!-- MY ENROLLMENTS CARD -->

<div class="col-md-3 mb-4">

<a href="myEnrollments.jsp"
   style="text-decoration:none;color:black;">

<div class="card text-center p-4">

<i class="fa-solid fa-book-open fa-3x text-warning"></i>

<h3 class="mt-3">

My Enrollments

</h3>

<p>

View My Enrolled Courses

</p>

</div>

</a>

</div>



<!-- ALL ENROLLMENTS CARD -->

<div class="col-md-4 mb-4">

<a href="allEnrollments.jsp"
   style="text-decoration:none;color:black;">

<div class="card text-center p-4">

<i class="fa-solid fa-users-gear fa-3x text-danger"></i>

<h3 class="mt-3">

All Enrollments

</h3>

<p>

View All Course Enrollments

</p>

</div>

</a>

</div>


</div>



<!-- ================= ACTION BUTTONS ================= -->

<div class="row mt-3">


<!-- VIEW REGISTERED STUDENTS -->

<div class="col-md-3">

<a href="viewstudents.jsp"
   class="btn btn-primary btn-lg action-btn">

<i class="fa-solid fa-list"></i>

View Registered Students

</a>

</div>



<!-- REGISTER NEW STUDENT -->

<div class="col-md-3">

<a href="register.jsp"
   class="btn btn-success btn-lg action-btn">

<i class="fa-solid fa-user-plus"></i>

Register New Student

</a>

</div>



<!-- VIEW MY ENROLLMENTS -->

<div class="col-md-3">

<a href="myEnrollments.jsp"
   class="btn btn-warning btn-lg action-btn">

<i class="fa-solid fa-book-open"></i>

My Enrollments

</a>

</div>



<!-- VIEW ALL ENROLLMENTS -->

<div class="col-md-3">

<a href="allEnrollments.jsp"
   class="btn btn-danger btn-lg action-btn">

<i class="fa-solid fa-users-gear"></i>

All Enrollments

</a>

</div>


</div>


</div>



<!-- ================= FOOTER ================= -->

<footer>

<h5>

Online Course Registration System

</h5>


<p>

Developed By <strong>Rishika Dubey</strong>

</p>


<p>

BE Computer Engineering | Mumbai University

</p>


<p>

© 2026 All Rights Reserved

</p>

</footer>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>


</body>

</html>