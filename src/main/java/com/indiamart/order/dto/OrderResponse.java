package com.indiamart.order.dto;

import java.time.LocalDate;
import com.indiamart.order.utility.OrderStatus;

public class OrderResponse {
	
	
	private long orderId;	
	private String customerName;
	private long mobileNumber;
	private String productName;
	private int productQuantity;
	private String deliveryAddress;
	private LocalDate orderDate;
	private OrderStatus status;
	public long getOrderId() {
		return orderId;
	}
	public void setOrderId(long orderId) {
		this.orderId = orderId;
	}
	public String getCustomerName() {
		return customerName;
	}
	public void setCustomerName(String customerName) {
		this.customerName = customerName;
	}
	public long getMobileNumber() {
		return mobileNumber;
	}
	public void setMobileNumber(long mobileNumber) {
		this.mobileNumber = mobileNumber;
	}
	public String getProductName() {
		return productName;
	}
	public void setProductName(String productName) {
		this.productName = productName;
	}
	public int getProductQuantity() {
		return productQuantity;
	}
	public void setProductQuantity(int productQuantity) {
		this.productQuantity = productQuantity;
	}
	public String getDeliveryAddress() {
		return deliveryAddress;
	}
	public void setDeliveryAddress(String deliveryAddress) {
		this.deliveryAddress = deliveryAddress;
	}
	public LocalDate getOrderDate() {
		return orderDate;
	}
	public void setOrderDate(LocalDate orderDate) {
		this.orderDate = orderDate;
	}
	public OrderStatus getStatus() {
		return status;
	}
	public void setStatus(OrderStatus status) {
		this.status = status;
	}
	@Override
	public String toString() {
		return "OrderResponse [orderId=" + orderId + ", customerName=" + customerName + ", mobileNumber=" + mobileNumber
				+ ", productName=" + productName + ", productQuantity=" + productQuantity + ", deliveryAddress="
				+ deliveryAddress + ", orderDate=" + orderDate + ", status=" + status + "]";
	}
		
}
