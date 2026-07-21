<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Admin Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
background:linear-gradient(135deg,#212529,#495057);
height:100vh;
display:flex;
justify-content:center;
align-items:center;
}

.card{
width:420px;
border-radius:15px;
box-shadow:0 10px 20px rgba(0,0,0,.4);
}

.card-header{
background:#0d6efd;
color:white;
text-align:center;
font-size:28px;
}

</style>

</head>

<body>

<div class="card">

<div class="card-header">

<i class="fa-solid fa-user-shield"></i>

Admin Login

</div>

<div class="card-body">

<form action="AdminLoginServlet" method="post">

<label>Username</label>

<input
type="text"
name="username"
class="form-control"
required>

<br>

<label>Password</label>

<input
type="password"
name="password"
class="form-control"
required>

<br>

<div class="d-grid">

<button
class="btn btn-primary">

Login

</button>

</div>

</form>

</div>

</div>

</body>
</html>