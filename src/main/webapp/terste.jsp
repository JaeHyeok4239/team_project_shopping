<%@page import="com.itwill.shopping.delivery.*"%>
<%@page import="java.util.*"%>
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
List<DeliveryInfo> deliveryInfoList = delivery.getDeliveryInfoList();
DeliveryInfo deliveryInfo = deliveryInfoList.get(0);


%>
</body>
</html>
<%= deliveryInfo.getDi_place()%><br>
<%= deliveryInfo.getDi_name()%><br>
<%= deliveryInfo.getDi_address1()%><br>
<%= deliveryInfo.getDi_address2()%><br>
<%= deliveryInfo.getDi_phone()%><br>
<%= deliveryInfo.getDi_comment()%><br>
