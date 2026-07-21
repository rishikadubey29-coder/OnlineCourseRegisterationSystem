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
<title>Registered Students</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:#f4f7fc;
}

.container{
    margin-top:40px;
}

.card{
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

.table th{
    background:#0d6efd;
    color:white;
}

.btn{
    border-radius:5px;
}

</style>

</head>


<body>


<div class="container">

<div class="card p-4">


<h2 class="text-center text-primary mb-4">
Registered Students
</h2>



<div class="mb-3 text-center">

<form action="SearchServlet" method="get">

<input type="text" 
name="keyword"
class="form-control d-inline"
style="width:300px;"
placeholder="Search Name or Email">


<button class="btn btn-primary">
Search
</button>


<a href="<%=request.getContextPath()%>/viewstudents.jsp"
class="btn btn-secondary">
Show All
</a>


</form>

</div>



<table class="table table-bordered table-hover">


<tr>

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Gender</th>
<th>Mobile</th>
<th>Address</th>
<th>Course</th>
<th>Action</th>

</tr>


<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;


try{


con=DBConnection.getConnection();


String sql="SELECT * FROM students";


ps=con.prepareStatement(sql);


rs=ps.executeQuery();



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


<td>


<a href="edit.jsp?id=<%=rs.getInt("id")%>"
class="btn btn-success btn-sm">

Edit

</a>



<a href="DeleteServlet?id=<%=rs.getInt("id")%>"
class="btn btn-danger btn-sm"
onclick="return confirm('Delete this student?');">

Delete

</a>


</td>


</tr>


<%

}


}

catch(Exception e){

%>

<tr>

<td colspan="8" class="text-danger text-center">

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

}

catch(Exception e){}

}


%>



</table>



<div class="text-center">

<a href="<%=request.getContextPath()%>/dashboard.jsp"
class="btn btn-primary">

Back To Dashboard

</a>


</div>


</div>

</div>


</body>
</html>