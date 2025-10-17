<%@page import="com.itwill.shopping.cart.CartService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="login_check.jsp"%>

<%
    if (request.getMethod().equalsIgnoreCase("GET")) {
        response.sendRedirect("product_list.jsp");
        return;
    }

    String cart_qtyStr = request.getParameter("cart_qty");
    String p_noStr = request.getParameter("p_no");

    CartService cartService = new CartService();
    cartService.addCart(sUserId, Integer.parseInt(p_noStr), Integer.parseInt(cart_qtyStr));
%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>장바구니 담기</title>
    <link rel="stylesheet" href="css/cart-popup.css" />
</head>
<body>
    <div class="popup-container">
        <img src="http://pics.gmkt.kr/pc/ko/item/vip/img_cartplus_n.png" alt="장바구니 아이콘" class="popup-icon" />
        <strong class="popup-message">상품을 장바구니에 담았습니다.</strong>

        <div class="popup-buttons">
            <button onclick="window.close(); opener.location.reload();">계속 쇼핑</button>
            <button onclick="window.close(); opener.location.href='cart_view.jsp';">장바구니 이동</button>
        </div>
    </div>
</body>
</html>
