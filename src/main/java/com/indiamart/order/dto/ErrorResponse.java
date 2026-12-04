package com.indiamart.order.dto;

import com.indiamart.order.utility.ErrorID;

public class ErrorResponse {
	ErrorID errorId;
	String errorMessage;
	public ErrorID getErrorId() {
		return errorId;
	}
	public void setErrorId(ErrorID errorId) {
		this.errorId = errorId;
	}
	public String getErrorMessage() {
		return errorMessage;
	}
	public void setErrorMessage(String errorMessage) {
		this.errorMessage = errorMessage;
	}
	
	
	
}
