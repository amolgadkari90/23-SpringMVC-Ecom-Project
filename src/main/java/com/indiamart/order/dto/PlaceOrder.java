package com.indiamart.order.dto;

public class PlaceOrder {
	
	private String customerName;
	private long mobileNumber;
	private String productName;
	private int productQuantity;
	private String deliveryAddress;
	
	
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
	@Override
	public String toString() {
		return "PlaceOrder [customerName=" + customerName + ", mobileNumber=" + mobileNumber + ", productName="
				+ productName + ", productQuantity=" + productQuantity + ", deliveryAddress=" + deliveryAddress + "]";
	}	

}
