<%@ page isELIgnored="false" isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Error | EmployeeHub</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #f8f9fa, #e0e7ff);
        margin: 0;
        padding: 0;
    }

    .error-container {
        width: 60%;
        margin: 80px auto;
        background: #ffffff;
        border-radius: 15px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        padding: 40px;
        text-align: center;
    }

    h1 {
        color: #dc3545;
        font-size: 2.2em;
        margin-bottom: 10px;
    }

    h2 {
        color: #343a40;
        font-size: 1.5em;
        margin-bottom: 30px;
    }

    table {
        width: 80%;
        margin: 0 auto;
        border-collapse: collapse;
        background-color: #f1f3f5;
        border-radius: 10px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 20px;
        text-align: left;
        border-bottom: 1px solid #dee2e6;
    }

    th {
        background-color: #007bff;
        color: white;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    td:first-child {
        font-weight: bold;
        color: #343a40;
        width: 30%;
    }

    tr:hover {
        background-color: #f8f9fa;
    }

    .home-button {
        display: inline-block;
        margin-top: 40px;
        padding: 12px 25px;
        background: #007bff;
        color: white;
        border-radius: 25px;
        text-decoration: none;
        font-weight: 600;
        transition: background 0.3s ease;
    }

    .home-button:hover {
        background: #0056b3;
    }

    .error-icon {
        font-size: 60px;
        color: #dc3545;
        margin-bottom: 15px;
    }

</style>
</head>

<body>
    <div class="error-container">
        <div class="error-icon">⚠️</div>
        <h1>Oops! Something Went Wrong</h1>
        <h2>Global Error Page (error.jsp)</h2>

        <table>
            <tr>
                <th>Field</th>
                <th>Details</th>
            </tr>
            <tr>
                <td>Status</td>
                <td>${status}</td>
            </tr>
            <tr>
                <td>Path</td>
                <td>${path}</td>
            </tr>
            <tr>
                <td>Message</td>
                <td>${message}</td>
            </tr>
            <tr>
                <td>Exception</td>
                <td>${exception}</td>
            </tr>
            <tr>
                <td>Timestamp</td>
                <td>${timestamp}</td>
            </tr>
            <tr>
                <td>Error</td>
                <td>${error}</td>
            </tr>
        </table>

        <a href="./" class="home-button">🏠 Back to Home</a>
    </div>
</body>
</html>
