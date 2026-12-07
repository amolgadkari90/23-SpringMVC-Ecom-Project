package com.indiamart.order.entity;

import java.time.LocalDate;

import com.indiamart.order.utility.OrderStatus;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name="projectorders")
public class OrderEntity {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "order_id")
	private long orderId;

	@Column(name = "customer_name")
	private String customerName;

	@Column(name ="mobile_number")	
	private long mobileNumber;

	@Column(name ="product_name")
	private String productName;

	@Column(name = "quantity")
	private int productQuantity;


	@Column(name = "delivery_address")
	private String deliveryAddress;

	@Column(name = "order_date")
	private LocalDate orderDate = LocalDate.now();

	@Column(name = "order_status")
	@Enumerated(EnumType.STRING)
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

	public OrderStatus getStatus() {
		return status;
	}

	public void setStatus(OrderStatus status) {
		this.status = status;
	}

	@Override
	public String toString() {
		return "OrderEntity [orderId=" + orderId + ", customerName=" + customerName + ", mobileNumber=" + mobileNumber
				+ ", productName=" + productName + ", productQuantity=" + productQuantity + ", deliveryAddress="
				+ deliveryAddress + ", orderDate=" + orderDate + ", status=" + status + "]";
	}
	
	

}
