<%@page import="com.itwill.shopping.order.OrderService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
/*
         1.주문번호받기
         2.주문삭제
           	- 주문상세테이블 delete
           	- 주문테이블 delete

if (request.getMethod().equalsIgnoreCase("GET")) {
	response.sendRedirect("order_list.jsp");
	return;
}
*/
String[] o_noStr = request.getParameterValues("o_no");
if(o_noStr!=null && o_noStr.length>0){
	for(int i=0; i<o_noStr.length; i++){
		OrderService orderService = new OrderService();
		orderService.deleteByOrderNo(Integer.parseInt(o_noStr[i]));

	}
}
response.sendRedirect("order_list.jsp");	
/*

*/
%>
