
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Track Order - IndiaMart</title>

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

        h1 {
            color: #1e40af;
            margin-bottom: 12px;
            font-size: 28px;
        }

        .subtitle {
            color: #777;
            margin-bottom: 30px;
            font-size: 14px;
        }

        label {
            display: block;
            text-align: left;
            margin-bottom: 10px;
            color: #333;
            font-weight: bold;
        }

        input[type="number"] {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccc;
            border-radius: 7px;
            font-size: 15px;
            margin-bottom: 22px;
            outline: none;
        }

        input[type="number"]:focus {
            border-color: #2563eb;
            box-shadow: 0 0 5px rgba(37,99,235,0.3);
        }

        input[type="submit"] {
            width: 100%;
            padding: 13px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        input[type="submit"]:hover {
            background: #1e40af;
            transform: translateY(-2px);
        }

        hr {
            border: none;
            border-top: 1px solid #eee;
            margin: 25px 0;
        }

        .home-link {
            display: inline-block;
            color: #2563eb;
            text-decoration: none;
            font-weight: bold;
            margin-top: 5px;
        }

        .home-link:hover {
            text-decoration: underline;
        }

    </style>
</head>

<body>

    <div class="container">

        <h1>Track Your Order</h1>

        <p class="subtitle">
            IndiaMart Ordering System
        </p>

        <form action="trackOrder" method="get">

            <label>Enter Order ID</label>

            <input type="number"
                   name="orderId"
                   placeholder="Enter your Order ID"
                   min="1"
                   required>

            <input type="submit" value="Track Order">

        </form>

        <hr>

        <a href="home" class="home-link">Go to Home</a>

    </div>

</body>
</html>
