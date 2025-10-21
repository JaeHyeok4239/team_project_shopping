<%@page import="com.itwill.shopping.delivery.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
DeliveryService deliveryService = new DeliveryService();
Delivery delivery = deliveryService.findDeliveryByOrderNo(1);
%>
</body>
</html>
<%= delivery%>
