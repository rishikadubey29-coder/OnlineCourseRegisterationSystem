<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.onlinecourse.DBConnection" %>

<%
    // Check if student is logged in
    if(session.getAttribute("studentName") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>All Course Enrollments</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


<style>

body{
    background:#f4f7fc;
}

.container{
    margin-top:40px;
}

.card{
    border:none;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

.table th{
    background:#0d6efd;
    color:white;
}

</style>

</head>


<body>


<!-- Navigation Bar -->

<nav class="navbar navbar-dark bg-primary">

<div class="container mt-0">

<a class="navbar-brand" href="dashboard.jsp">

<i class="fa-solid fa-graduation-cap"></i>

Online Course Registration

</a>


<a href="dashboard.jsp"
   class="btn btn-light">

Back Dashboard

</a>

</div>

</nav>



<!-- Main Content -->

<div class="container">

<div class="card p-4">


<h2 class="text-center text-primary mb-4">

<i class="fa-solid fa-users"></i>

All Course Enrollments

</h2>



<div class="table-responsive">

<table class="table table-bordered table-hover text-center">


<thead>

<tr>

<th>Enrollment ID</th>

<th>Student Email</th>

<th>Course Name</th>

<th>Enrollment Date</th>

</tr>

</thead>



<tbody>


<%

Connection con = null;

PreparedStatement ps = null;

ResultSet rs = null;


try{

    con = DBConnection.getConnection();


    String sql = "SELECT * FROM course_enrollment "
               + "ORDER BY enrollment_date DESC";


    ps = con.prepareStatement(sql);


    rs = ps.executeQuery();


    boolean hasData = false;


    while(rs.next()){

        hasData = true;

%>


<tr>

<td>

<%=rs.getInt("id")%>

</td>


<td>

<%=rs.getString("student_email")%>

</td>


<td>

<%=rs.getString("course_name")%>

</td>


<td>

<%=rs.getTimestamp("enrollment_date")%>

</td>

</tr>


<%

    }


    if(!hasData){

%>


<tr>

<td colspan="4"
    class="text-danger text-center">

No Course Enrollments Found

</td>

</tr>


<%

    }


}catch(Exception e){

%>


<tr>

<td colspan="4"
    class="text-danger text-center">

Error: <%=e.getMessage()%>

</td>

</tr>


<%

}finally{


    try{

        if(rs != null)
            rs.close();

        if(ps != null)
            ps.close();

        if(con != null)
            con.close();

    }catch(Exception e){

        e.printStackTrace();

    }

}

%>


</tbody>

</table>

</div>



<!-- Back Button -->

<div class="text-center">

<a href="dashboard.jsp"
   class="btn btn-primary">

<i class="fa-solid fa-arrow-left"></i>

Back To Dashboard

</a>

</div>


</div>

</div>


</body>

</html>