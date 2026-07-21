<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // Get the course selected from the Courses page
    String selectedCourse = request.getParameter("course");

    // If no course was selected, keep it empty
    if (selectedCourse == null) {
        selectedCourse = "";
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Student Registration</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body {
    background: #eef2f7;
}

.card {
    border: none;
    border-radius: 15px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

.card-header {
    background: #0d6efd;
    color: white;
    text-align: center;
    font-size: 28px;
    font-weight: bold;
    border-radius: 15px 15px 0 0 !important;
}

.btn-register {
    background: #198754;
    color: white;
    font-size: 18px;
}

.btn-register:hover {
    background: #157347;
}

</style>

</head>

<body>

<div class="container mt-5 mb-5">

<div class="row justify-content-center">

<div class="col-md-8">

<div class="card">

<!-- Header -->

<div class="card-header">

<i class="fa-solid fa-user-graduate"></i>

Student Registration

</div>


<!-- Card Body -->

<div class="card-body">

<form action="RegisterServlet" method="post">


<!-- Student Name and Email -->

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">
Student Name
</label>

<input type="text"
       class="form-control"
       name="studentName"
       placeholder="Enter Full Name"
       required>

</div>


<div class="col-md-6 mb-3">

<label class="form-label">
Email
</label>

<input type="email"
       class="form-control"
       name="email"
       placeholder="Enter Email"
       required>

</div>

</div>


<!-- Password and Mobile -->

<div class="row">

<div class="col-md-6 mb-3">

<label class="form-label">
Password
</label>

<input type="password"
       class="form-control"
       name="password"
       placeholder="Enter Password"
       required>

</div>


<div class="col-md-6 mb-3">

<label class="form-label">
Mobile Number
</label>

<input type="text"
       class="form-control"
       name="mobile"
       maxlength="10"
       placeholder="Enter Mobile Number"
       required>

</div>

</div>


<!-- Gender -->

<div class="mb-3">

<label class="form-label">
Gender
</label>

<br>

<div class="form-check form-check-inline">

<input class="form-check-input"
       type="radio"
       name="gender"
       value="Male"
       required>

<label class="form-check-label">
Male
</label>

</div>


<div class="form-check form-check-inline">

<input class="form-check-input"
       type="radio"
       name="gender"
       value="Female">

<label class="form-check-label">
Female
</label>

</div>

</div>


<!-- Address -->

<div class="mb-3">

<label class="form-label">
Address
</label>

<textarea
    class="form-control"
    name="address"
    rows="3"
    placeholder="Enter Your Address"
    required></textarea>

</div>


<!-- Course -->

<div class="mb-3">

<label class="form-label">
Select Course
</label>

<select
    class="form-select"
    name="course"
    required>

<option value="">
Choose Course
</option>


<option value="Java Programming"
    <%= "Java Programming".equals(selectedCourse) ? "selected" : "" %>>
    Java Programming
</option>


<option value="Database Management"
    <%= "Database Management".equals(selectedCourse) ? "selected" : "" %>>
    Database Management
</option>


<option value="Cloud Computing"
    <%= "Cloud Computing".equals(selectedCourse) ? "selected" : "" %>>
    Cloud Computing
</option>


<option value="Python Full Stack"
    <%= "Python Full Stack".equals(selectedCourse) ? "selected" : "" %>>
    Python Full Stack
</option>


<option value="Data Analytics"
    <%= "Data Analytics".equals(selectedCourse) ? "selected" : "" %>>
    Data Analytics
</option>


<option value="Artificial Intelligence"
    <%= "Artificial Intelligence".equals(selectedCourse) ? "selected" : "" %>>
    Artificial Intelligence
</option>


<option value="Cyber Security"
    <%= "Cyber Security".equals(selectedCourse) ? "selected" : "" %>>
    Cyber Security
</option>

</select>

</div>


<!-- Register Button -->

<div class="d-grid">

<button type="submit"
        class="btn btn-register">

<i class="fa-solid fa-user-plus"></i>

Register

</button>

</div>


</form>


<hr>


<!-- Login -->

<div class="text-center">

Already Registered?

<a href="login.jsp">

Login Here

</a>

</div>


</div>

</div>

</div>

</div>

</div>


</body>

</html>