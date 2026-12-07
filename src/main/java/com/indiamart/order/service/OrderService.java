package com.indiamart.order.service;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.CannotCreateTransactionException;

import com.indiamart.order.dto.OrderResponse;
import com.indiamart.order.dto.PlaceOrder;
import com.indiamart.order.entity.OrderEntity;
import com.indiamart.order.repository.OrderRepository;
import com.indiamart.order.utility.OrderStatus;
import com.indiamart.order.exceptions.InvalidCustomerNameException;
import com.indiamart.order.exceptions.InvalidDeliveryAddressException;
import com.indiamart.order.exceptions.InvalidMobileNumberException;
import com.indiamart.order.exceptions.InvalidProductNameException;
import com.indiamart.order.exceptions.InvalidProductQuantityException;
import com.indiamart.order.exceptions.OrderNotFoundException;
import com.indiamart.order.exceptions.UnableToPlaceOrderException;

@Service
public class OrderService {
	
	@Autowired
	OrderRepository orderRepository;

	public OrderResponse placeOrder(PlaceOrder request)  {
		
		//TODO: add Validation 
		//Validate mobile number if 10 digit
	    long number = request.getMobileNumber();
	    if (number < 1000000000L || number > 9999999999L) {
	        throw new InvalidMobileNumberException("Invalid mobile number: must be a 10-digit number: " + number);
	    }
		
		//validate name
		String customerName = request.getCustomerName();
		
	    if (customerName == null || customerName.isBlank()) {
	        throw new InvalidCustomerNameException("Customer name cannot be blank");
	    }
		
		//Validate quantity
		
		int productQuantity = request.getProductQuantity();
		if (productQuantity <= 0) {
	        throw new InvalidProductQuantityException("Product quantity must be positive: " + productQuantity);
	    }
		
		//Validate Address
		
		String deliveryAddress = request.getDeliveryAddress();
		if (deliveryAddress == null || deliveryAddress.isBlank()) {
	        throw new InvalidDeliveryAddressException("Delivery address cannot be blank");
	    }
		
		//Validate product name 
		
		String productName = request.getProductName();
		if (productName == null || productName.isBlank()) {
	        throw new InvalidProductNameException("Product name cannot be blank");
	    }
		
		
		OrderEntity orderEntity = new OrderEntity();
		orderEntity.setCustomerName(customerName);
		orderEntity.setDeliveryAddress(deliveryAddress);
		orderEntity.setMobileNumber(number);
		orderEntity.setProductName(productName);
		orderEntity.setProductQuantity(productQuantity);
		orderEntity.setStatus(OrderStatus.PLACED);
		
		
		
		OrderEntity savedOrder = null;
		try {
			savedOrder = orderRepository.save(orderEntity);
		} catch (CannotCreateTransactionException e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		
		//System.out.println("OrderService.placeOrder() -> " + savedOrder.getOrderId());
		
		
		if (savedOrder == null) {
	        throw new UnableToPlaceOrderException("Failed to save order");
	    }
		
		OrderResponse response = new OrderResponse();
		
		response.setCustomerName(savedOrder.getCustomerName());
		response.setMobileNumber(savedOrder.getMobileNumber());
		response.setDeliveryAddress(savedOrder.getDeliveryAddress());
		response.setOrderId(savedOrder.getOrderId());
		response.setProductName(savedOrder.getProductName());
		response.setProductQuantity(savedOrder.getProductQuantity());
		response.setStatus(savedOrder.getStatus());
		response.setOrderDate(savedOrder.getOrderDate());
		
		
		return response;
		
		
		
		
		
	}

	public OrderResponse getOrder(long orderId) {
		
		System.out.println(orderId);
		//Validate quantity		
		if (orderId <= 0) {
	        throw new OrderNotFoundException("Order not found for Order ID: " + orderId);
	    }

		OrderEntity savedOrder = orderRepository.findById(orderId)
				.orElseThrow(() -> new OrderNotFoundException("Order not found for Order ID: " + orderId));
		OrderResponse response = new OrderResponse();
		response.setCustomerName(savedOrder.getCustomerName());
		response.setMobileNumber(savedOrder.getMobileNumber());
		response.setDeliveryAddress(savedOrder.getDeliveryAddress());
		response.setOrderId(savedOrder.getOrderId());
		response.setProductName(savedOrder.getProductName());
		response.setProductQuantity(savedOrder.getProductQuantity());
		response.setStatus(savedOrder.getStatus());
		response.setOrderDate(savedOrder.getOrderDate());

		return response;

	}

}
