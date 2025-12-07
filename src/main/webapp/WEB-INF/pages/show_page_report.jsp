<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EmployeeHub | Employee Report</title>
    <style>
        body {
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to bottom right, #e3f2fd, #ffffff);
            margin: 0;
            padding: 0;
        }

        h1, h2 {
            text-align: center;
            color: #0d47a1;
        }

        h1 {
            margin-top: 20px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .table-container {
            margin: 30px auto;
            width: 90%;
            background-color: #fff;
            border-radius: 12px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.15);
            overflow: hidden;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 15px;
        }

        th {
            background-color: #1565c0;
            color: white;
            text-transform: uppercase;
            padding: 10px;
        }

        td {
            text-align: center;
            padding: 10px;
            border-bottom: 1px solid #e0e0e0;
        }

        tr:hover {
            background-color: #f1f8ff;
            transition: 0.2s ease-in;
        }

        .pagination {
            text-align: center;
            margin: 20px 0;
        }

        .pagination a {
            text-decoration: none;
            color: #1565c0;
            background-color: #e3f2fd;
            border: 1px solid #90caf9;
            padding: 6px 10px;
            border-radius: 5px;
            margin: 0 3px;
            font-weight: bold;
        }

        .pagination a:hover {
            background-color: #1565c0;
            color: #fff;
        }

        .btn-container {
            text-align: center;
            margin: 40px 0;
        }

        .btn-container a {
            text-decoration: none;
            color: white;
            background-color: #2e7d32;
            padding: 10px 25px;
            border-radius: 8px;
            font-size: 16px;
            margin: 10px;
            display: inline-block;
            transition: 0.2s;
        }

        .btn-container a.home {
            background-color: #0288d1;
        }

        .btn-container a:hover {
            opacity: 0.85;
        }

        .result-msg {
            text-align: center;
            color: #d32f2f;
            font-weight: bold;
            margin-top: 20px;
            font-size: 18px;
        }

        img.action-icon {
            width: 24px;
            height: 24px;
            vertical-align: middle;
        }
    </style>
</head>
<body>

<h1>Employee Report (Paginated)</h1>

<c:choose>
    <c:when test="${!empty pageData}">
        <h2>Page ${pageData.getNumber() + 1} of ${pageData.getTotalPages()}</h2>

        <div class="table-container">
            <table>
                <tr>
                    <th>Emp No</th>
                    <th>Name</th>
                    <th>Address</th>
                    <th>Designation</th>
                    <th>Salary</th>
                    <th>Gross</th>
                    <th>Net</th>
                    <th>Actions</th>
                </tr>
                <c:forEach var="emp" items="${pageData.getContent()}">
                    <tr>
                        <td>${emp.empno}</td>
                        <td>${emp.ename}</td>
                        <td>${emp.eaddrs}</td>
                        <td>${emp.desg}</td>
                        <td>${emp.salary}</td>
                        <td>${emp.grossSalary}</td>
                        <td>${emp.netSalary}</td>
                        <td>
                            <a href="edit?no=${emp.empno}">
                                <img src="images/edit.jpg" class="action-icon" title="Edit Employee">
                            </a>
                            &nbsp;&nbsp;
                            <a href="delete?no=${emp.empno}" onclick="return confirm('Do you want to delete this employee?')">
                                <img src="images/delete.jpg" class="action-icon" title="Delete Employee">
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </div>

        <div class="pagination">
            <c:if test="${!pageData.isFirst()}">
                <a href="page_report?page=0">First</a>
                <a href="page_report?page=${pageData.getNumber()-1}">Previous</a>
            </c:if>

            <c:forEach var="i" begin="1" end="${pageData.getTotalPages()}">
                <a href="page_report?page=${i-1}">[${i}]</a>
            </c:forEach>

            <c:if test="${!pageData.isLast()}">
                <a href="page_report?page=${pageData.getNumber()+1}">Next</a>
                <a href="page_report?page=${pageData.getTotalPages()-1}">Last</a>
            </c:if>
        </div>
    </c:when>

    <c:otherwise>
        <h2 style="color:red;">No employee records found.</h2>
    </c:otherwise>
</c:choose>

<div class="result-msg">${resultMsg}</div>

<div class="btn-container">
    <a href="add">Add Employee</a>
    <a href="./" class="home">Home</a>
</div>

</body>
</html>
