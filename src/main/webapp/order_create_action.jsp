<%@page import="com.itwill.shopping.cart.CartService"%>
<%@page import="com.itwill.shopping.order.Order"%>
<%@page import="com.itwill.shopping.order.OrderService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
  
<%
	
	/*
	주문생성
	*/
   	if(request.getMethod().equalsIgnoreCase("GET")){
   		response.sendRedirect("shop_main.jsp");
   		return;
   	}
    /*파라메타받기*/
    String buyType = request.getParameter("buyType");
	if (buyType == null){
		buyType = "";
	}
	String[] cart_noStr_array = request.getParameterValues("cart_no");
	if(cart_noStr_array==null){
		cart_noStr_array=new String[]{};
	}
	String address=request.getParameter("address");
	
	/********************세션으로부터 주문데이타뽑기***********************/
	Order order=(Order)session.getAttribute("order");
	if(order==null){
		response.sendRedirect("product_list.jsp");
		return;
	}
	/*********************************************************************/
	
	order.setO_address(address);
	
	OrderService orderService=new OrderService();
	if (buyType.equals("cart")) {
		orderService.create(order);
	}else if(buyType.equals("cart_select")){
		orderService.create(order,cart_noStr_array);
	}else if(buyType.equals("direct")){
		orderService.create(order,cart_noStr_array);
	}
	/********************세션으로부터 주문데이타 삭제***********************/
	session.removeAttribute("order");
	response.sendRedirect("order_list.jsp");
    %>