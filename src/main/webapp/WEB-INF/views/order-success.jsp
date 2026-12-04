<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page isELIgnored="false" %>
<!DOCTYPE html>
<body>

Coming soon!

<h1>Placed Order details</h1>
<hr>
    Order Id: ${orderDetails.orderId} <br>
    Customer name: ${orderDetails.customerName} <br>
    Mobile number: ${orderDetails.mobileNumber} <br>
    Product name: ${orderDetails.productName} <br>
    Product quantity: ${orderDetails.productQuantity} <br>
    Delivery address: ${orderDetails.deliveryAddress} <br>
    Order date: ${orderDetails.orderDate} <br>
    Order status: ${orderDetails.status} <br>
    
<hr>

<a href="home">Go to Home</a>
</body>
</html>