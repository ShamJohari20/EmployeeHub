<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>EmployeeHub | Employee Management System</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e3f2fd 0%, #ffffff 100%);
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Navbar */
        .navbar {
            background-color: #0d6efd;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
            color: #fff !important;
            letter-spacing: 0.5px;
        }
        .nav-link {
            color: #f8f9fa !important;
            font-weight: 500;
            transition: 0.3s;
        }
        .nav-link:hover {
            color: #ffd700 !important;
        }

        /* Main Card */
        .card {
            border: none;
            border-radius: 25px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            background-color: #fff;
            padding: 60px 50px;
            max-width: 700px;
            width: 90%;
            text-align: center;
            margin: 80px auto;
            transition: 0.4s;
        }
        .card:hover {
            transform: translateY(-5px);
        }

        /* Centered Logo Styling */
        .logo-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 30px;
        }
        .logo {
            width: 140px;
            height: 140px;
            object-fit: contain;
            border-radius: 50%;
            background: #ffffff;
            box-shadow: 0 8px 25px rgba(13, 110, 253, 0.3);
            padding: 10px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .logo:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 30px rgba(13, 110, 253, 0.5);
        }

        h1 {
            color: #0d6efd;
            font-weight: 700;
            font-size: 2.5rem;
            margin-bottom: 10px;
        }

        h5 {
            color: #6c757d;
            font-weight: 500;
            margin-bottom: 25px;
        }

        p {
            color: #555;
            font-size: 16px;
            margin-bottom: 25px;
        }

        /* Buttons */
        .btn-custom {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            font-size: 17px;
            font-weight: 600;
            background: linear-gradient(45deg, #0d6efd, #007bff);
            border: none;
            color: #fff;
            border-radius: 12px;
            padding: 12px 28px;
            text-decoration: none;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 4px 10px rgba(13, 110, 253, 0.3);
        }
        .btn-custom img {
            width: 28px;
            height: 28px;
        }
        .btn-custom:hover {
            background: linear-gradient(45deg, #084298, #0a58ca);
            transform: translateY(-3px);
            box-shadow: 0 6px 16px rgba(13, 110, 253, 0.5);
        }

        .btn-group {
            display: flex;
            flex-direction: column;
            gap: 18px;
            margin-top: 30px;
        }

        /* Footer */
        footer {
            text-align: center;
            font-size: 14px;
            color: #6c757d;
            margin-top: auto;
            padding: 20px;
        }
        footer span {
            color: #0d6efd;
            font-weight: 600;
        }

        /* Animation */
        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
        .card {
            animation: fadeIn 1s ease-in-out;
        }
    </style>
</head>
<body>

<!-- Navigation Bar 
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container-fluid px-5">
        <a class="navbar-brand" href="#">EmployeeHub</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link" href="#">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="add_employee">Employees</a></li>
                <li class="nav-item"><a class="nav-link" href="report">Reports</a></li>
                <li class="nav-item"><a class="nav-link" href="#">About</a></li>
            </ul>
        </div>
    </div>
</nav>  -->

<!-- Main Content -->
<div class="card">
    <div class="logo-container">
        <img src="images/emphublogo.png" alt="EmployeeHub Logo" class="logo">
    </div>

    <h1>Welcome to <span style="color:#0d6efd;">EmployeeHub</span></h1>
    <h5>Smart Employee Management System</h5>

  <!--  <p>Seamlessly manage employees, generate reports, and track performance — all from one intuitive dashboard.</p>-->

    <div class="btn-group">
        <a href="report" class="btn-custom">
           
            Generate Employee Report
        </a>

        <a href="page_report" class="btn-custom">
            Paginated Report
        </a>

        <a href="add" class="btn-custom">
            Add New Employee
        </a>
    </div>
</div>

<!-- Footer -->
<footer>
    © 2025 <span>EmployeeHub</span> — Empowering Smart Workforce Management.
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
	