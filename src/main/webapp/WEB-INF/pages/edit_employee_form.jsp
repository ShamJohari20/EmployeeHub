<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="frm" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>EmployeeHub | Edit Employee</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e3f2fd 0%, #ffffff 100%);
            font-family: 'Poppins', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .form-card {
            background-color: #fff;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            padding: 40px;
            width: 100%;
            max-width: 550px;
            animation: fadeIn 1s ease-in-out;
        }

        h1 {
            text-align: center;
            color: #0d6efd;
            font-weight: 700;
            margin-bottom: 25px;
            text-shadow: 0 2px 4px rgba(13, 110, 253, 0.2);
        }

        label {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }

        input[type="text"],
        input[type="number"] {
            border-radius: 10px;
            border: 1px solid #ced4da;
            padding: 10px 15px;
            width: 100%;
            transition: all 0.3s ease;
        }

        input:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 5px rgba(13, 110, 253, 0.3);
            outline: none;
        }

        input[readonly] {
            background-color: #f8f9fa;
            cursor: not-allowed;
        }

        .btn-custom {
            font-weight: 600;
            font-size: 16px;
            border-radius: 10px;
            padding: 12px 20px;
            transition: all 0.3s ease;
        }

        .btn-update {
            background: linear-gradient(45deg, #198754, #20c997);
            color: #fff;
            border: none;
        }

        .btn-update:hover {
            background: linear-gradient(45deg, #146c43, #0f5132);
            transform: translateY(-2px);
        }

        .btn-reset {
            background-color: #dee2e6;
            color: #000;
            border: none;
        }

        .btn-reset:hover {
            background-color: #adb5bd;
            transform: translateY(-2px);
        }

        .btn-group {
            display: flex;
            justify-content: space-between;
            margin-top: 25px;
        }

        .back-home {
            text-align: center;
            margin-top: 25px;
        }

        .back-home a {
            color: #0d6efd;
            text-decoration: none;
            font-weight: 600;
        }

        .back-home a:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>

<body>

<div class="form-card">
    <h1>Edit Employee Details</h1>

    <frm:form modelAttribute="emp">
        <div class="mb-3">
            <label for="empno">Employee No</label>
            <frm:input path="empno" id="empno" cssClass="form-control" readonly="true"/>
        </div>

        <div class="mb-3">
            <label for="ename">Name</label>
            <frm:input path="ename" id="ename" cssClass="form-control" placeholder="Enter employee name"/>
        </div>

        <div class="mb-3">
            <label for="eaddrs">Address</label>
            <frm:input path="eaddrs" id="eaddrs" cssClass="form-control" placeholder="Enter address"/>
        </div>

        <div class="mb-3">
            <label for="desg">Designation</label>
            <frm:input path="desg" id="desg" cssClass="form-control" placeholder="Enter designation"/>
        </div>

        <div class="mb-3">
            <label for="salary">Salary</label>
            <frm:input path="salary" id="salary" cssClass="form-control" type="number" placeholder="Enter salary"/>
        </div>

        <div class="btn-group">
            <input type="submit" value="Update Employee" class="btn btn-custom btn-update"/>
            <input type="reset" value="Cancel" class="btn btn-custom btn-reset"/>
        </div>
    </frm:form>

    <div class="back-home">
        <a href="./">← Back to Home</a>
    </div>
</div>

</body>
</html>
