<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.onlinecourse.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

.container{
    width:450px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:8px;
    box-shadow:0 0 10px gray;
}

h2{
    text-align:center;
    color:#0066cc;
}

label{
    font-weight:bold;
}

input,textarea,select{
    width:100%;
    padding:10px;
    margin:8px 0 15px;
}

input[type=submit]{
    background:#0066cc;
    color:white;
    border:none;
    cursor:pointer;
}

</style>

</head>

<body>

<div class="container">

<h2>Edit Student</h2>

<%

int id=Integer.parseInt(request.getParameter("id"));

Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement("SELECT * FROM students WHERE id=?");

ps.setInt(1,id);

ResultSet rs=ps.executeQuery();

if(rs.next()){

%>

<form action="UpdateServlet" method="post">

<input type="hidden" name="id" value="<%=rs.getInt("id")%>">

<label>Student Name</label>
<input type="text" name="studentName" value="<%=rs.getString("student_name")%>" required>

<label>Email</label>
<input type="email" name="email" value="<%=rs.getString("email")%>" required>

<label>Password</label>
<input type="text" name="password" value="<%=rs.getString("password")%>" required>

<label>Gender</label>

<select name="gender">
    <option value="Male" <%=rs.getString("gender").equals("Male")?"selected":""%>>Male</option>
    <option value="Female" <%=rs.getString("gender").equals("Female")?"selected":""%>>Female</option>
</select>

<label>Mobile</label>
<input type="text" name="mobile" value="<%=rs.getString("mobile")%>" required>

<label>Address</label>
<textarea name="address"><%=rs.getString("address")%></textarea>

<label>Course</label>
<input type="text" name="course" value="<%=rs.getString("course")%>" required>

<input type="submit" value="Update Student">

</form>

<%
}

rs.close();
ps.close();
con.close();

%>

</div>

</body>
</html>