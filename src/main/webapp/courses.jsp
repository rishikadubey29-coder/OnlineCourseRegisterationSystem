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
<title>Available Courses</title>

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
    transition:.3s;
    box-shadow:0 5px 15px rgba(0,0,0,.1);
}

.card:hover{
    transform:translateY(-8px);
    box-shadow:0 10px 20px rgba(0,0,0,.2);
}

.navbar{
    box-shadow:0 2px 10px rgba(0,0,0,.2);
}

.course-icon{
    font-size:55px;
    color:#0d6efd;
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

<i class="fa-solid fa-arrow-left"></i>

Dashboard

</a>

</div>

</nav>

<div class="container mt-5">

<h2 class="text-center text-primary mb-4">

Available Professional Courses

</h2>

<div class="row">

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

con=DBConnection.getConnection();

String sql="SELECT * FROM courses";

ps=con.prepareStatement(sql);

rs=ps.executeQuery();

while(rs.next()){

%>

<div class="col-md-4 mb-4">

<div class="card h-100">

<div class="card-body text-center">

<i class="fa-solid fa-book-open course-icon"></i>

<h4 class="mt-3">

<%=rs.getString("course_name")%>

</h4>

<hr>

<p>

<b>Duration :</b>

<%=rs.getString("duration")%>

</p>

<p>

<b>Trainer :</b>

<%=rs.getString("trainer")%>

</p>

<p>

<b>Fees :</b>

₹ <%=rs.getDouble("fees")%>

</p>

<p>

<%=rs.getString("description")%>

</p>

<form action="EnrollServlet" method="post">

<input type="hidden"
name="courseName"
value="<%=rs.getString("course_name")%>">

<button class="btn btn-success w-100">

<i class="fa-solid fa-user-plus"></i>

Enroll Now

</button>

</form>

</div>

</div>

</div>

<%

}

}catch(Exception e){

%>

<div class="alert alert-danger">

<%=e.getMessage()%>

</div>

<%

}finally{

try{

if(rs!=null) rs.close();
if(ps!=null) ps.close();
if(con!=null) con.close();

}catch(Exception e){}

}

%>

</div>

<div class="text-center mt-4 mb-5">

<a href="dashboard.jsp" class="btn btn-primary">

<i class="fa-solid fa-house"></i>

Back To Dashboard

</a>

</div>

</div>

</body>
</html>