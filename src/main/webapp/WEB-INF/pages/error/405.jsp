<%@ page isELIgnored="false" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>405 - Method Not Allowed</title>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #fdfbfb, #ebedee);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }

        .error-box {
            background: #ffffff;
            border-radius: 15px;
            box-shadow: 0px 4px 20px rgba(0,0,0,0.1);
            width: 60%;
            max-width: 700px;
            padding: 30px 40px;
            text-align: center;
            border-top: 6px solid #fd7e14;
        }

        .error-icon {
            font-size: 55px;
            color: #fd7e14;
            margin-bottom: 10px;
        }

        h1 {
            color: #fd7e14;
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
            text-align: left;
        }

        th {
            background-color: #fff3cd;
            color: #856404;
        }

        td {
            background-color: #fff8e1;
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

        .tip {
            font-size: 0.95em;
            color: #6c757d;
            margin-top: 15px;
        }
    </style>
</head>

<body>
    <div class="error-box">
        <div class="error-icon">🚫</div>
        <h1>405 - Method Not Allowed</h1>
        <h2>Oops! The request method is not supported for this resource.</h2>

        <table>
            <tr><th>Status</th><td>${status}</td></tr>
            <tr><th>Path</th><td>${path}</td></tr>
            <tr><th>Message</th><td>${message}</td></tr>
            <tr><th>Exception</th><td>${exception}</td></tr>
            <tr><th>Timestamp</th><td>${timestamp}</td></tr>
            <tr><th>Error</th><td>${error}</td></tr>
        </table>

        <a href="${pageContext.request.contextPath}/" class="btn">🏠 Back to Home</a>
        <p class="tip">Try using the correct HTTP method (GET, POST, etc.) or return to the homepage.</p>
    </div>
</body>
</html>
