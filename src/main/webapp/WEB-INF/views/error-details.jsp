
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error - IndiaMart</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #e0f2fe, #dbeafe);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .container {
            background: white;
            width: 450px;
            padding: 40px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
        }

        .error-icon {
            width: 65px;
            height: 65px;
            line-height: 65px;
            margin: 0 auto 20px;
            border-radius: 50%;
            background: #fee2e2;
            color: #dc2626;
            font-size: 35px;
            font-weight: bold;
        }

        h1 {
            color: #dc2626;
            font-size: 30px;
            margin-bottom: 15px;
        }

        .subtitle {
            color: #777;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .error-message {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #b91c1c;
            padding: 18px;
            border-radius: 8px;
            margin-bottom: 25px;
            font-size: 15px;
            overflow-wrap: anywhere;
        }

        h2 {
            color: #333;
            font-size: 17px;
            margin-bottom: 25px;
        }

        .home-link {
            display: block;
            padding: 13px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }

        .home-link:hover {
            background: #1e40af;
            transform: translateY(-2px);
        }

        .footer {
            margin-top: 25px;
            color: #999;
            font-size: 12px;
        }

    </style>
</head>

<body>

    <div class="container">

        <div class="error-icon">!</div>

        <h1>Oops! Something Went Wrong</h1>

        <p class="subtitle">
            IndiaMart Ordering System
        </p>

        <div class="error-message">
            <strong>Error Message:</strong>
            <br><br>
            ${error.errorMessage}
        </div>

        <h2>Please return to the home page and try again.</h2>

        <a href="home" class="home-link">
            Go to Home
        </a>

        <div class="footer">
            IndiaMart Ordering System
        </div>

    </div>

</body>
</html>
