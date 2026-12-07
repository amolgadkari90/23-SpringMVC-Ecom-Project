package com.indiamart.order.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.indiamart.order.dto.ErrorResponse;
import com.indiamart.order.dto.OrderResponse;
import com.indiamart.order.dto.PlaceOrder;
import com.indiamart.order.service.OrderService;

@Controller
@RequestMapping("/orders")
public class OrderController {
	
	
	/* TODO: Add log later*/
	
	//Service dependency 
	@Autowired 					// Managed by Spring  
	OrderService orderService;
	
	
	
	@GetMapping("test")
	public String test(){
		
		return "test";		
	}
	
	
	@PostMapping("/placeOrder")	
	public ModelAndView placeOrder(@ModelAttribute PlaceOrder request){
		
		ModelAndView modelNView = new ModelAndView();
		System.out.println("OrderController.placeOrder() -> " + request.getCustomerName());
		
		OrderResponse placedOrder = null;
			
		try {			
			placedOrder = orderService.placeOrder(request);
		} catch (Exception e) {
			e.printStackTrace();
			ErrorResponse errorResponse = new ErrorResponse();
			errorResponse.setErrorMessage(e.getMessage());
			modelNView.addObject("error", errorResponse);
			modelNView.setViewName("error-details");
			return modelNView;
		}
		
		
		modelNView.addObject("orderDetails", placedOrder);
		modelNView.setViewName("order-success");
		
		return modelNView;
		
	}
	
	
	@GetMapping("/trackOrder")	
	public ModelAndView placeOrder(@RequestParam(value = "orderId", required = true) long orderId){
		
		ModelAndView modelNView = new ModelAndView();
		
		System.out.println("OrderController.placeOrder() -> " + orderId);
		OrderResponse orderDetails = null;
		try {
			orderDetails = orderService.getOrder(orderId);
		} catch (Exception e) {
			e.printStackTrace();
			ErrorResponse errorResponse = new ErrorResponse();
			errorResponse.setErrorMessage(e.getMessage());
			modelNView.addObject("error", errorResponse);
			modelNView.setViewName("error-details");
			return modelNView;
		}	
		
		
		
		modelNView.addObject("orderDetails", orderDetails);
		modelNView.setViewName("order-success");
		
		return modelNView;
		
	}
	
	
	
	
		
	/*For navigation*/
	
	@GetMapping("home")
	public String home(){
		
		return "home";		
	}
	
	
	@GetMapping("placeOrderForm")
	public String placeOrder(){
		
		return "place-order";	
		
	}
	
	
	@GetMapping("trackorderForm")
	public String trackOrder(){
		
		return "track-order";	
		
	}
	

}
