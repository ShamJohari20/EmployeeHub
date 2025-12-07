<%@ page isELIgnored="false" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Client Error - 4xx</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .error-box {
            background: #ffffff;
            padding: 35px 45px;
            border-radius: 15px;
            box-shadow: 0 4px 25px rgba(0, 0, 0, 0.1);
            width: 60%;
            max-width: 750px;
            text-align: center;
            border-top: 6px solid #dc3545;
        }

        .error-icon {
            font-size: 65px;
            color: #dc3545;
            margin-bottom: 10px;
        }

        h1 {
            color: #dc3545;
            font-size: 2.4em;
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
            margin-bottom: 25px;
        }

        th, td {
            border: 1px solid #dee2e6;
            padding: 10px 15px;
            text-align: left;
        }

        th {
            background-color: #f8d7da;
            color: #721c24;
        }

        td {
            background-color: #fff5f5;
            color: #333;
        }

        .btn {
            background-color: #007bff;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 25px;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .tip {
            margin-top: 15px;
            color: #6c757d;
            font-size: 0.95em;
        }
    </style>
</head>

<body>
    <div class="error-box">
        <div class="error-icon">⚠️</div>
        <h1>4xx - Client Side Error</h1>
        <h2>Something went wrong with your request!</h2>

        <table>
            <tr><th>Status</th><td>${status}</td></tr>
            <tr><th>Path</th><td>${path}</td></tr>
            <tr><th>Message</th><td>${message}</td></tr>
            <tr><th>Exception</th><td>${exception}</td></tr>
            <tr><th>Timestamp</th><td>${timestamp}</td></tr>
            <tr><th>Error</th><td>${error}</td></tr>
        </table>

        <a href="${pageContext.request.contextPath}/" class="btn">🏠 Back to Home</a>
        <p class="tip">Please check your input, request URL, or method and try again.</p>
    </div>
</body>
</html>
