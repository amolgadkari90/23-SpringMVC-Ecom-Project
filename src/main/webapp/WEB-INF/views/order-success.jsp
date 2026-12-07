
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Details - IndiaMart</title>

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
            width: 550px;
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

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 12px;
            text-align: center;
            border-radius: 7px;
            margin-bottom: 25px;
            font-weight: bold;
        }

        .details {
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            overflow: hidden;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 14px;
            border-bottom: 1px solid #eee;
            gap: 15px;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .label {
            color: #555;
            font-weight: bold;
        }

        .value {
            color: #1e40af;
            text-align: right;
            overflow-wrap: anywhere;
        }

        .status {
            background: #dbeafe;
            color: #1d4ed8;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
        }

        .home-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            padding: 13px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 7px;
            font-weight: bold;
            transition: 0.3s;
        }

        .home-link:hover {
            background: #1e40af;
        }

        @media (max-width: 500px) {
            .container {
                width: 100%;
                padding: 22px;
            }

            .detail-row {
                font-size: 13px;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <h1>Order Confirmation</h1>

        <p class="subtitle">IndiaMart Ordering System</p>

        <div class="success">
            Your order has been placed successfully!
        </div>

        <div class="details">

            <div class="detail-row">
                <span class="label">Order ID</span>
                <span class="value">${orderDetails.orderId}</span>
            </div>

            <div class="detail-row">
                <span class="label">Customer Name</span>
                <span class="value">${orderDetails.customerName}</span>
            </div>

            <div class="detail-row">
                <span class="label">Mobile Number</span>
                <span class="value">${orderDetails.mobileNumber}</span>
            </div>

            <div class="detail-row">
                <span class="label">Product Name</span>
                <span class="value">${orderDetails.productName}</span>
            </div>

            <div class="detail-row">
                <span class="label">Product Quantity</span>
                <span class="value">${orderDetails.productQuantity}</span>
            </div>

            <div class="detail-row">
                <span class="label">Delivery Address</span>
                <span class="value">${orderDetails.deliveryAddress}</span>
            </div>

            <div class="detail-row">
                <span class="label">Order Date</span>
                <span class="value">${orderDetails.orderDate}</span>
            </div>

            <div class="detail-row">
                <span class="label">Order Status</span>
                <span class="value">
                    <span class="status">${orderDetails.status}</span>
                </span>
            </div>

        </div>

        <a href="home" class="home-link">Go to Home</a>

    </div>

</body>
</html>
