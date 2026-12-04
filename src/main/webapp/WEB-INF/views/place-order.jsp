<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Place order</title>
</head>
<body>

<form action="placeOrder" method="post">

Customer name: 		<input type="text" name="customerName">
<br><br>
Mobile number: 		<input type="text" name="mobileNumber">
<br><br>
Product name: 		<input type="text" name="productName">
<br><br>
Product quantity: 	<input type="text" name="productQuantity">
<br><br>
Delivery address: 	<input type="text" name="deliveryAddress">
<br><br>

<input type="submit" value ="Place Order">
<hr>

</form>

<a href="home">Go to Home</a>

</body>
</html>