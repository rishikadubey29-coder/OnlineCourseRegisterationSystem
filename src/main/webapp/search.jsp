<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Result</title>

<style>

body{
    font-family:Arial;
    background:#f2f2f2;
}

table{
    width:90%;
    margin:30px auto;
    border-collapse:collapse;
    background:white;
}

th,td{
    border:1px solid black;
    padding:10px;
    text-align:center;
}

th{
    background:#0066cc;
    color:white;
}

a{
    text-decoration:none;
    padding:8px 15px;
    background:#0066cc;
    color:white;
    border-radius:5px;
}

</style>

</head>

<body>

<h2 align="center">Search Result</h2>

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Gender</th>
<th>Mobile</th>
<th>Address</th>
<th>Course</th>

</tr>

<%

ResultSet rs=(ResultSet)request.getAttribute("rs");

if(rs!=null){

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("student_name")%></td>
<td><%=rs.getString("email")%></td>
<td><%=rs.getString("gender")%></td>
<td><%=rs.getString("mobile")%></td>
<td><%=rs.getString("address")%></td>
<td><%=rs.getString("course")%></td>

</tr>

<%

}

}

%>

</table>

<center>

<br>

<a href="viewStudents.jsp">Back</a>

</center>

</body>
</html>