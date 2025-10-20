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
<link rel="stylesheet" href="css/main.css">
<style>
   body { background-color: #121212; color: #eee; font-family: Arial, sans-serif; }
    .product-review-form {
        background-color: #1f1f1f;
        padding: 15px;
        margin-bottom: 20px;
        border-radius: 8px;
        width: 50%;
   		margin: 200px auto 500px;
    }
    .product-review-form h2{
    	text-align: center;
    	margin: 30px auto 50px;
       
    }
   
    label { display: block; margin-top: 8px; font-weight: bold; }
    input[type=text], textarea, select {
        width: 100%;
        padding: 6px;
        margin: 10px auto;
        background-color: #2a2a2a;
        border: 1px solid #444;
        border-radius: 4px;
        color: #eee;
    }
    /* ✅ 버튼 중앙 정렬 */
    .submit-container {
         text-align: center;
        margin-top: 25px;
    }
    input[type=submit] {
       width: 100%;
        padding: 10px 30px;
        background-color: #007acc;
        border: none;
        border-radius: 4px;
        color: white;
        cursor: pointer;
        transition: background-color 0.2s ease;
    }
    input[type=submit]:hover {
        background-color: #005fa3;
        transform: translateY(-2px);
    }
</style>
</head>
<body>
<jsp:include page="header.jsp" />



<%for (OrderItem orderItem : orderItemList){
		Product product =orderItem.getProduct();
		if(product == null)
			out.println("주문하신 상품이 존재하지 않습니다.");
	%>
<div class="product-review-form">
<h2 ><%=order.getO_no()%>번 주문 리뷰 작성</h2>
    <h3><%=product.getP_name()  %></h3>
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
        
      <div class="submit-container">
            <input type="submit" value="리뷰 등록">
        </div>
    </form>
</div>
<%} %>


<jsp:include page="footer.jsp" />

</body>

<<<<<<< HEAD
</html>
=======
</html>
>>>>>>> branch 'master' of https://github.com/2025-07-JAVA-DEVELOPER-162/team_project_shopping.git
