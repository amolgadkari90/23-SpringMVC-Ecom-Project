
<!DOCTYPE html>
<html>
<head>
    <title>IndiaMart Ordering System</title>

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
            font-size: 27px;
            margin-bottom: 15px;
        }

        p {
            color: #666;
            margin-bottom: 30px;
            font-size: 15px;
        }

        .btn {
            display: block;
            text-decoration: none;
            background: #2563eb;
            color: white;
            padding: 14px;
            margin: 15px 0;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }

        .btn:hover {
            background: #1e40af;
            transform: translateY(-3px);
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

        <h1>Welcome to IndiaMart</h1>

        <p>Ordering Management System</p>

        <a href="orders/placeOrderForm" class="btn">
            🛒 Place Order
        </a>

        <a href="orders/trackorderForm" class="btn">
            📦 Track Order
        </a>

        <div class="footer">
            © 2026 IndiaMart Ordering System
        </div>

    </div>

</body>
</html>
