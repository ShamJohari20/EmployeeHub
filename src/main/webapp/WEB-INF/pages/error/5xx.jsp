<%@ page isELIgnored="false" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>5xx Server Error</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #2f2f2f, #1a1a1a);
            color: #f5f5f5;
            text-align: center;
            margin: 0;
            padding: 0;
        }

        h1 {
            color: #ff4d4d;
            margin-top: 50px;
            font-size: 2.2em;
            text-shadow: 2px 2px 5px rgba(0,0,0,0.3);
        }

        h2 {
            color: #ffd700;
            font-size: 1.3em;
            margin-bottom: 20px;
        }

        table {
            background: #222;
            border: 2px solid #555;
            border-collapse: collapse;
            width: 70%;
            margin: 30px auto;
            box-shadow: 0 4px 20px rgba(0,0,0,0.5);
            border-radius: 10px;
            overflow: hidden;
        }

        td {
            padding: 12px 20px;
            border: 1px solid #555;
            text-align: left;
            font-size: 1em;
        }

        td:first-child {
            background-color: #ff4d4d;
            color: white;
            font-weight: bold;
            width: 30%;
        }

        td:last-child {
            background-color: #333;
            color: #e6e6e6;
        }

        .btn {
            display: inline-block;
            margin-top: 25px;
            background-color: #007bff;
            color: white;
            padding: 10px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s ease;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        footer {
            margin-top: 40px;
            font-size: 0.9em;
            color: #999;
        }
    </style>
</head>
<body>
    <h1>⚙️ 5xx Error Page (Server Side Errors)</h1>
    <h2>The Error Details are:</h2>

    <table>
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

    <a href="${pageContext.request.contextPath}/" class="btn">🏠 Back to Home</a>

    <footer>
        <p>EmployeeHub © 2025 | Please contact system admin if issue persists.</p>
    </footer>
</body>
</html>
