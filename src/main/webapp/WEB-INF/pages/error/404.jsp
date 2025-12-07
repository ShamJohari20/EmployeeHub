<%@ page isELIgnored="false" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>404 - Page Not Found</title>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            color: #333;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }

        .error-container {
            background-color: white;
            border-radius: 15px;
            box-shadow: 0px 4px 20px rgba(0,0,0,0.1);
            width: 60%;
            max-width: 700px;
            padding: 30px 40px;
            text-align: center;
            border-top: 6px solid #dc3545;
        }

        h1 {
            color: #dc3545;
            font-size: 2.2em;
            margin-bottom: 10px;
        }

        h2 {
            color: #495057;
            font-size: 1.3em;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 0 auto 25px;
            font-size: 1em;
        }

        th, td {
            border: 1px solid #dee2e6;
            padding: 10px 15px;
        }

        th {
            background-color: #f1f3f5;
            text-align: left;
            color: #495057;
        }

        td {
            background-color: #f8f9fa;
        }

        .btn {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
            transition: background-color 0.3s;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .icon {
            font-size: 50px;
            color: #dc3545;
            margin-bottom: 10px;
        }
    </style>
</head>

<body>
    <div class="error-container">
        <div class="icon"></div>
        <h1>404 - Page Not Found</h1>
        <h2>Oops! The page you’re looking for doesn’t exist or has been moved.</h2>

        <table>
            <tr><th>Status</th><td>${status}</td></tr>
            <tr><th>Path</th><td>${path}</td></tr>
            <tr><th>Message</th><td>${message}</td></tr>
            <tr><th>Exception</th><td>${exception}</td></tr>
            <tr><th>Timestamp</th><td>${timestamp}</td></tr>
            <tr><th>Error</th><td>${error}</td></tr>
        </table>

        <a href="${pageContext.request.contextPath}/" class="btn">Back to Home</a>
    </div>
</body>
</html>
