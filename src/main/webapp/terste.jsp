    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 480px;
            margin: 30px auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 6px;
            background-color: #fafafa;
        }
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }
        input[type="text"], input[type="tel"], input[type="number"] {
            width: 100%;
            padding: 8px;
            margin-top: 6px;
            box-sizing: border-box;
            border-radius: 4px;
            border: 1px solid #ccc;
        }
        button {
            margin-top: 20px;
            padding: 10px 16px;
            font-size: 16px;
            border: none;
            background-color: #0077cc;
            color: white;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #005fa3;
        }
    </style><%@page import="com.itwill.shopping.delivery.*"%>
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
<%= deliveryInfo.getDi_place()%><br>
<%= deliveryInfo.getDi_name()%><br>
<%= deliveryInfo.getDi_address1()%><br>
<%= deliveryInfo.getDi_address2()%><br>
<%= deliveryInfo.getDi_phone()%><br>
<%= deliveryInfo.getDi_comment()%><br>

di_place 배송지명 <br>
di_name 받는사람 이름 <br>
di_phone 전화번호 <br>
di_address1 주소1 <br>
di_address2 주소2 <br>
di_comment 배송시 주의사항<br>
    <h2>배송지 입력</h2>
    <form action="terste_insert.jsp"" method="POST">
    	<input type="hidden"  id="di_no" name="di_no" >
        <label for="recipientName">배송지명</label>
        <input type="text" id="di_place" name="di_place" required placeholder="배송지명을 입력하세요" />    
        <label for="recipientName">수령인 이름</label>
        <input type="text" id="di_name" name="di_name" required placeholder="이름을 입력하세요" />

        <label for="phone">휴대폰 번호</label>
        <input type="tel" id="di_phone" name="di_phone" required placeholder="예: 010-1234-5678" pattern="[0-9\-]+" />


        <label for="address">주소</label>
        <input type="text" id="di_address1" name="di_address1" required placeholder="도로명 주소를 입력하세요" />

        <label for="detailAddress">상세주소</label>
        <input type="text" id="di_address2" name="di_address2" placeholder="아파트명, 동/호수 등" />

        <label for="postcode">베송시 주의 사항</label>
        <input type="text" id="di_comment" name="di_comment" required placeholder="배송시 주의사항을 입력하세요" />
        <button type="submit">배송지 저장</button>
    </form>
</body>
</html>
</body>
</html>

