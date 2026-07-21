<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.onlinecourse.DBConnection" %>

<%
if(session.getAttribute("email")==null){
    response.sendRedirect("login.jsp");
    return;
}

String email=(String)session.getAttribute("email");

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

String name="";
String mobile="";
String address="";
String course="";

try{

con=DBConnection.getConnection();

ps=con.prepareStatement("SELECT * FROM students WHERE email=?");

ps.setString(1,email);

rs=ps.executeQuery();

if(rs.next()){

name=rs.getString("student_name");
mobile=rs.getString("mobile");
address=rs.getString("address");
course=rs.getString("course");

}

}catch(Exception e){
e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>My Profile</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body style="background:#f4f7fc;">

<div class="container mt-5">

<div class="card shadow p-4">

<h2 class="text-center text-primary">

My Profile

</h2>

<form action="UpdateProfileServlet" method="post">

<div class="mb-3">

<label>Name</label>

<input
type="text"
name="studentName"
class="form-control"
value="<%=name%>"
required>

</div>

<div class="mb-3">

<label>Email</label>

<input
type="email"
class="form-control"
value="<%=email%>"
readonly>

</div>

<div class="mb-3">

<label>Mobile</label>

<input
type="text"
name="mobile"
class="form-control"
value="<%=mobile%>">

</div>

<div class="mb-3">

<label>Address</label>

<textarea
name="address"
class="form-control"><%=address%></textarea>

</div>

<div class="mb-3">

<label>Course</label>

<input
type="text"
class="form-control"
value="<%=course%>"
readonly>

</div>

<button
class="btn btn-success">

Update Profile

</button>

<a
href="dashboard.jsp"
class="btn btn-primary">

Dashboard

</a>

</form>

</div>

</div>

</body>

</html>