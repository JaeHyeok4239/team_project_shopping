<%@page import="com.itwill.shopping.order.OrderItem"%>
<%@page import="com.itwill.shopping.order.Order"%>
<%@page import="java.util.List"%>
<%@page import="com.itwill.shopping.order.OrderService"%>
<%@page import="com.itwill.shopping.review.Review"%>
<%@page import="com.itwill.shopping.review.ReviewService"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>



<%@ include file="login_check.jsp" %>



<%


if (sUserId == null) {
    response.sendRedirect("user_login_form.jsp");
    return;
}

OrderService orderService = new OrderService();
List<Order> orderList = orderService.orderWithOrderItemList(sUserId);

if(orderList == null || orderList.isEmpty()) {
%>
    <p>주문 내역이 없습니다.</p>
<%
    return;
}

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>주문 상품별 리뷰 작성</title>
<style>
    body { background-color: #121212; color: #eee; font-family: Arial, sans-serif; }
    .product-review-form {
        background-color: #1f1f1f;
        padding: 15px;
        margin-bottom: 20px;
        border-radius: 8px;
    }
    label { display: block; margin-top: 8px; font-weight: bold; }
    input[type=text], textarea, select {
        width: 100%;
        padding: 6px;
        margin-top: 4px;
        background-color: #2a2a2a;
        border: 1px solid #444;
        border-radius: 4px;
        color: #eee;
    }
    input[type=submit] {
        margin-top: 10px;
        padding: 8px 16px;
        background-color: #007acc;
        border: none;
        border-radius: 4px;
        color: white;
        cursor: pointer;
    }
    input[type=submit]:hover {
        background-color: #005fa3;
        
    }
</style>
</head>
<body>

<h2>주문한 상품별 리뷰 작성</h2>

<%
for(Order order : orderList) {
	
    List<OrderItem> orderItemList =  order.getOrderItemList();
 // 디버깅 출력 코드 삽입 시작
    out.println("orderItemList size: " + (orderItemList != null ? orderItemList.size() : "null") + "<br>");

    if(orderItemList == null || orderItemList.isEmpty()) {
        continue; // 아이템 없으면 다음 주문으로
    }
    
    	for(OrderItem  orderItem : orderItemList ){
    	Product product = orderItem.getProduct();	
    	 // 제품 이름 출력 (디버깅)
        out.println("product: " + (product != null ? product.getP_name() : "null") + "<br>");
    	
    if(product == null) continue;
    	
%>

<div class="product-review-form">
    <h3><%= product.getP_name() %></h3>
    <form action="review_insert_action.jsp" method="post">
        <input type="hidden" name="p_no" value="<%= product.getP_no() %>">
        
        <!-- 작성자는 서버에서 세션값으로 처리하므로 폼에서 입력 안 받음 -->

        <label for="re_content_<%= product.getP_no() %>">리뷰 내용</label>
        <textarea id="re_content_<%= product.getP_no() %>" name="re_content" rows="4" required></textarea>
        
        <label for="re_rating_<%= product.getP_no() %>">별점</label>
        <select id="re_rating_<%= product.getP_no() %>" name="re_rating" required>
            <option value="">별점을 선택하세요</option>
            <option value="5">5점</option>
            <option value="4">4점</option>
            <option value="3">3점</option>
            <option value="2">2점</option>
            <option value="1">1점</option>
        </select>
        
        <input type="submit" value="리뷰 등록">
    </form>
</div>

<%
    	}
    	} // end for
%>

</body>
</html>
