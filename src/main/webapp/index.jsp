<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Course Registration System</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

<style>

body{
    background:#f8f9fa;
}

/* Navbar */
.navbar{
    box-shadow:0px 2px 8px rgba(0,0,0,0.2);
}

/* Hero Section */
.hero{
    background:linear-gradient(to right,#0d6efd,#4facfe);
    color:white;
    padding:80px 20px;
    text-align:center;
}

.hero h1{
    font-size:48px;
    font-weight:bold;
}

.hero p{
    font-size:20px;
}

/* Course Cards */
.card{
    transition:0.3s;
}

.card:hover{
    transform:translateY(-8px);
    box-shadow:0px 5px 15px rgba(0,0,0,0.3);
}

/* Footer */
footer{
    background:#212529;
    color:white;
    padding:20px;
    margin-top:50px;
    text-align:center;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand" href="#">
<i class="fa-solid fa-graduation-cap"></i>
Online Course Registration
</a>

<div>

<a href="register.jsp" class="btn btn-light me-2">
<i class="fa-solid fa-user-plus"></i>
Register
</a>

<a href="login.jsp" class="btn btn-warning">
<i class="fa-solid fa-right-to-bracket"></i>
Login
</a>

</div>

</div>

</nav>

<!-- Hero Section -->

<section class="hero">

<div class="container">

<h1>Online Course Registration System</h1>

<p>Learn Today. Lead Tomorrow.</p>

<br>

<a href="register.jsp" class="btn btn-light btn-lg me-3">

Register Now

</a>

<a href="login.jsp" class="btn btn-dark btn-lg">

Student Login

</a>

</div>

</section>

<!-- Courses -->

<div class="container mt-5">

<h2 class="text-center mb-4">

Our Popular Courses

</h2>

<div class="row">

<div class="col-md-4 mb-4">

<div class="card">

<div class="card-body text-center">

<i class="fa-brands fa-java fa-3x text-primary"></i>

<h4 class="mt-3">Java Full Stack</h4>

<p>Learn Java, Spring Boot, MySQL, HTML, CSS, JavaScript and React.</p>

</div>

</div>

</div>

<div class="col-md-4 mb-4">

<div class="card">

<div class="card-body text-center">

<i class="fa-brands fa-python fa-3x text-success"></i>

<h4 class="mt-3">Python Full Stack</h4>

<p>Master Python, Django, Flask, SQL and Frontend Development.</p>

</div>

</div>

</div>

<div class="col-md-4 mb-4">

<div class="card">

<div class="card-body text-center">

<i class="fa-solid fa-chart-line fa-3x text-danger"></i>

<h4 class="mt-3">Data Analytics</h4>

<p>Excel, SQL, Power BI, Python and Machine Learning Basics.</p>

</div>

</div>

</div>

<div class="col-md-4 mb-4">

<div class="card">

<div class="card-body text-center">

<i class="fa-solid fa-robot fa-3x text-info"></i>

<h4 class="mt-3">Artificial Intelligence</h4>

<p>AI, Deep Learning, Neural Networks and Generative AI.</p>

</div>

</div>

</div>

<div class="col-md-4 mb-4">

<div class="card">

<div class="card-body text-center">

<i class="fa-solid fa-shield-halved fa-3x text-warning"></i>

<h4 class="mt-3">Cyber Security</h4>

<p>Ethical Hacking, Network Security and Penetration Testing.</p>

</div>

</div>

</div>

<div class="col-md-4 mb-4">

<div class="card">

<div class="card-body text-center">

<i class="fa-solid fa-cloud fa-3x text-primary"></i>

<h4 class="mt-3">Cloud Computing</h4>

<p>AWS, Azure, Google Cloud, Docker and Kubernetes.</p>

</div>

</div>

</div>

</div>

</div>

<!-- Features -->

<div class="container mt-5">

<div class="row text-center">

<div class="col-md-4">

<h3>🎓 Expert Trainers</h3>

<p>Learn from industry professionals.</p>

</div>

<div class="col-md-4">

<h3>💼 Placement Assistance</h3>

<p>Interview preparation and career guidance.</p>

</div>

<div class="col-md-4">

<h3>📜 Certification</h3>

<p>Receive a course completion certificate.</p>

</div>

</div>

</div>

<!-- Footer -->

<footer>

<h5>Online Course Registration System</h5>

<p>Developed by <strong>Rishika Dubey</strong></p>

<p>BE Computer Engineering | Mumbai University</p>

<p>© 2026 All Rights Reserved</p>

</footer>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>