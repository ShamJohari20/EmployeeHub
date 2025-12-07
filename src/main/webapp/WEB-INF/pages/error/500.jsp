<%@ page isELIgnored="false" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Server Error - 500</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #2c2c2c, #1a1a1a);
            color: #f8f9fa;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .error-box {
            background: #343a40;
            padding: 35px 45px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.4);
            width: 65%;
            max-width: 800px;
            text-align: center;
            border-top: 6px solid #ff4d4d;
        }

        .error-icon {
            font-size: 70px;
            color: #ff4d4d;
            margin-bottom: 15px;
        }

        h1 {
            color: #ff4d4d;
            font-size: 2.4em;
            margin-bottom: 10px;
        }

        h2 {
            color: #f1f1f1;
            font-size: 1.3em;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 25px;
            border-radius: 8px;
            overflow: hidden;
        }

        th, td {
            border: 1px solid #555;
            padding: 12px 16px;
            text-align: left;
        }

        th {
            background-color: #ff4d4d;
            color: #fff;
        }

        td {
            background-color: #212529;
            color: #e9ecef;
        }

        .btn {
            background-color: #0d6efd;
            color: white;
            text-decoration: none;
            padding: 10px 22px;
            border-radius: 25px;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .btn:hover {
            background-color: #0b5ed7;
        }

        .tip {
            margin-top: 15px;
            color: #adb5bd;
            font-size: 0.95em;
        }

    </style>
</head>

<body>
    <div class="error-box">
        <div class="error-icon">💥</div>
        <h1>500 - Server Error</h1>
        <h2>Something went wrong on our end. Please try again later.</h2>

        <table>
            <tr><th>Status</th><td>${status}</td></tr>
            <tr><th>Path</th><td>${path}</td></tr>
            <tr><th>Message</th><td>${message}</td></tr>
            <tr><th>Exception</th><td>${exception}</td></tr>
            <tr><th>Timestamp</th><td>${timestamp}</td></tr>
            <tr><th>Error</th><td>${error}</td></tr>
        </table>

        <a href="${pageContext.request.contextPath}/" class="btn">🏠 Back to Home</a>
        <p class="tip">If this issue persists, please contact the system administrator.</p>
    </div>
</body>
</html>
