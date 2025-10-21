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
String di_no = request.getParameter("di_no");
String di_place = request.getParameter("di_place");
String di_name = request.getParameter("di_name");
String di_phone = request.getParameter("di_phone");
String di_address1 = request.getParameter("di_address1");
String di_address2 = request.getParameter("di_address2");
String di_comment = request.getParameter("di_comment");







DeliveryService deliveryService = new DeliveryService();
Delivery delivery = deliveryService.findDeliveryByOrderNo(1);
List<DeliveryInfo> deliveryInfoList = delivery.getDeliveryInfoList();
DeliveryInfo deliveryInfo = deliveryInfoList.get(0);


%>
<%= di_no%><br>
<%= di_place%><br>
<%= di_name%><br>
<%= di_phone%><br>
<%= di_address1%><br>
<%= di_address2%><br>
<%= di_comment%><br>

di_place 배송지명 <br>
di_name 받는사람 이름 <br>
di_phone 전화번호 <br>
di_address1 주소1 <br>
di_address2 주소2 <br>
di_comment 배송시 주의사항<br>

</html>
</body>
</html>

