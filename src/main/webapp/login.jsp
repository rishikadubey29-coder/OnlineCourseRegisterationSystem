<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:linear-gradient(135deg,#0d6efd,#6ea8fe);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

.card{
    border:none;
    border-radius:20px;
    box-shadow:0px 10px 25px rgba(0,0,0,0.3);
}

.card-header{
    background:#0d6efd;
    color:white;
    text-align:center;
    font-size:28px;
    font-weight:bold;
    border-radius:20px 20px 0 0 !important;
}

.btn-login{
    background:#198754;
    color:white;
    font-size:18px;
}

.btn-login:hover{
    background:#157347;
}

</style>

</head>

<body>

<div class="container">

<div class="row justify-content-center">

<div class="col-md-5">

<div class="card">

<div class="card-header">

<i class="fa-solid fa-user-lock"></i>

Student Login

</div>

<div class="card-body">

<form action="LoginServlet" method="post">

<div class="mb-3">

<label class="form-label">
<i class="fa-solid fa-envelope"></i>
Email
</label>

<input
type="email"
name="email"
class="form-control"
placeholder="Enter Email"
required>

</div>

<div class="mb-3">

<label class="form-label">
<i class="fa-solid fa-lock"></i>
Password
</label>

<input
type="password"
name="password"
class="form-control"
placeholder="Enter Password"
required>

</div>

<div class="d-grid">

<button class="btn btn-login" type="submit">

<i class="fa-solid fa-right-to-bracket"></i>

Login

</button>

</div>

</form>

<hr>

<div class="text-center">

Don't have an account?

<a href="register.jsp">

Register Here

</a>

</div>

</div>

</div>

</div>

</div>

</div>

</body>
</html>