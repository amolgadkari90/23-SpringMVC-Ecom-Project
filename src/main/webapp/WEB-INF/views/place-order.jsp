<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Place Order - IndiaMart</title>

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
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
        }

        h1 {
            text-align: center;
            color: #1e40af;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-bottom: 7px;
            color: #333;
            font-weight: bold;
            font-size: 14px;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 7px;
            font-size: 14px;
            outline: none;
        }

        input[type="text"]:focus {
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
        }

        .home-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #2563eb;
            text-decoration: none;
            font-weight: bold;
        }

        .home-link:hover {
            text-decoration: underline;
        }

        hr {
            border: none;
            border-top: 1px solid #eee;
            margin-top: 25px;
        }
    </style>
</head>

<body>

    <div class="container">

        <h1>Place Your Order</h1>
        <p class="subtitle">IndiaMart Ordering System</p>

        <form action="placeOrder" method="post">

            <label>Customer Name</label>
            <input type="text" name="customerName"
                   placeholder="Enter customer name" required>

            <label>Mobile Number</label>
            <input type="text" name="mobileNumber"
                   placeholder="Enter mobile number" required>

            <label>Product Name</label>
            <input type="text" name="productName"
                   placeholder="Enter product name" required>

            <label>Product Quantity</label>
            <input type="text" name="productQuantity"
                   placeholder="Enter quantity" required>

            <label>Delivery Address</label>
            <input type="text" name="deliveryAddress"
                   placeholder="Enter delivery address" required>

            <input type="submit" value="Place Order">

        </form>

        <hr>

        <a href="home" class="home-link">Go to Home</a>

    </div>

</body>
</html>
