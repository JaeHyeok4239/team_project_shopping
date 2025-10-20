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
String o_noStr = request.getParameter("o_no");
OrderService orderService = new OrderService();
Order order = orderService.orderWithOrderItem(Integer.parseInt(o_noStr));
List<OrderItem> orderItemList = order.getOrderItemList();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>주문한 상품 리뷰</title>
<style>
    body {
        background-color: #121212;
        color: #eee;
        font-family: Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .review-container {
        width: 100%;
        max-width: 600px;
        padding: 20px;
        background-color: #1f1f1f;
        border-radius: 8px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.6);
        overflow-y: auto;
        box-sizing: border-box;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #ffcc00;
    }

    .product-review-form {
        background-color: #2a2a2a;
        padding: 15px;
        margin-bottom: 20px;
        border-radius: 8px;
    }

    label {
        display: block;
        margin-top: 8px;
        font-weight: bold;
    }

    input[type="text"], textarea, select {
        width: 100%;
        padding: 8px;
        margin-top: 4px;
        background-color: #333;
        border: 1px solid #444;
        border-radius: 4px;
        color: #eee;
    }

    input[type="submit"] {
        margin-top: 10px;
        padding: 10px 20px;
        background-color: #007acc;
        border: none;
        border-radius: 4px;
        color: white;
        cursor: pointer;
        width: 100%;
    }

    input[type="submit"]:hover {
        background-color: #005fa3;
    }
</style>
</head>
<body>

<div class="review-container">
    <h2>리뷰 작성</h2>

    <% for (OrderItem orderItem : orderItemList) {
        Product product = orderItem.getProduct();
        if (product == null)
            out.println("주문하신 상품이 존재하지 않습니다.");
    %>
    <div class="product-review-form">
        <h3><%= product.getP_name() %></h3>
        <form action="review_insert_action.jsp" method="post">
            <input type="hidden" name="p_no" value="<%= product.getP_no() %>">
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
    <% } %>
</div>

</body>
</html>
