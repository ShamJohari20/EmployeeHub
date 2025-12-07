<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>EmployeeHub | Employee Report</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e3f2fd 0%, #ffffff 100%);
            font-family: 'Poppins', sans-serif;
            padding: 40px 0;
        }

        .page-title {
            text-align: center;
            color: #0d6efd;
            font-weight: 700;
            font-size: 2.5rem;
            margin-bottom: 30px;
            text-shadow: 0 2px 4px rgba(13, 110, 253, 0.2);
        }

        .table-container {
            background: #ffffff;
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            width: 90%;
            max-width: 1100px;
            margin: auto;
            animation: fadeIn 1s ease-in-out;
        }

        table {
            width: 100%;
        }

        thead th {
            background: linear-gradient(45deg, #0d6efd, #007bff);
            color: #fff;
            text-transform: uppercase;
            font-size: 15px;
            text-align: center;
            vertical-align: middle;
            padding: 12px;
        }

        tbody td {
            text-align: center;
            vertical-align: middle;
            font-size: 15px;
            padding: 10px;
        }

        tbody tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        tbody tr:hover {
            background-color: #e9f3ff;
            transition: 0.3s ease;
        }

        .action-icons img {
            width: 28px;
            height: 28px;
            margin: 0 5px;
            transition: transform 0.2s ease;
        }

        .action-icons img:hover {
            transform: scale(1.2);
        }

        .btn-custom {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            font-size: 16px;
            font-weight: 600;
            background: linear-gradient(45deg, #0d6efd, #007bff);
            border: none;
            color: #fff;
            border-radius: 10px;
            padding: 12px 25px;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(13, 110, 253, 0.3);
        }

        .btn-custom img {
            width: 24px;
            height: 24px;
        }

        .btn-custom:hover {
            background: linear-gradient(45deg, #0a58ca, #084298);
            transform: translateY(-2px);
        }

        .bottom-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
        }

        .result-msg {
            text-align: center;
            font-size: 18px;
            color: #198754;
            font-weight: 600;
            margin-top: 25px;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>

<body>

<h1 class="page-title">Employee Report</h1>

<c:choose>
    <c:when test="${!empty empsList}">
        <div class="table-container">
            <table class="table table-bordered table-hover align-middle">
                <thead>
                <tr>
                    <th>Emp No</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Designation</th>
                    <th>Salary</th>
                    <th>Gross Salary</th>
                    <th>Net Salary</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="emp" items="${empsList}">
                    <tr>
                        <td>${emp.empno}</td>
                        <td>${emp.ename}</td>
                        <td>${emp.eaddrs}</td>
                        <td>${emp.desg}</td>
                        <td>${emp.salary}</td>
                        <td>${emp.grossSalary}</td>
                        <td>${emp.netSalary}</td>
                        <td class="action-icons">
                            <a href="edit?no=${emp.empno}" title="Edit">
                                <img src="images/edit.jpg" alt="Edit">
                            </a>
                            <a href="delete?no=${emp.empno}" title="Delete"
                               onclick="return confirm('Do you really want to delete this record?')">
                                <img src="images/delete.jpg" alt="Delete">
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </c:when>

    <c:otherwise>
        <h3 style="color:red; text-align:center;">No Employee Records Found!</h3>
    </c:otherwise>
</c:choose>

<c:if test="${not empty resultMsg}">
    <div class="result-msg">${resultMsg}</div>
</c:if>

<div class="bottom-buttons">
    <a href="add" class="btn-custom">
        <img src="images/add.jpg" alt="Add">
        Add Employee
    </a>

    <a href="./" class="btn-custom">
        <img src="images/home.jpg" alt="Home">
        Home
    </a>
</div>

</body>
</html>
