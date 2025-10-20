<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.order.OrderItem"%>
<%@page import="com.itwill.shopping.order.Order"%>
<%@page import="com.itwill.shopping.order.OrderService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>


<%
String o_noStr = request.getParameter("o_no");
if (o_noStr == null || o_noStr.equals("")) {
	response.sendRedirect("order_list.jsp");
	return;
}

OrderService orderService = new OrderService();
Order order = orderService.orderWithOrderItem(Integer.parseInt(o_noStr));
if (order == null) {
	response.sendRedirect("product_list.jsp?Cg_no=1");
	return;
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8" />
<title>쇼핑몰 관리 - 주문 상세 내역</title>
<link rel="stylesheet" href="css/main.css">
<link rel="stylesheet" href="css/dark_order_detail.css" />
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Montserrat:wght@500;700&display=swap"
	rel="stylesheet" />
</head>
<body>
	<jsp:include page="header.jsp" />
	<main class="main-content">
		<h2 class="page-title">주문 상세 내역</h2>
		<form name="f" method="post" action="order_delete_action.jsp">
			<input type="hidden" name="o_no" value="<%=order.getO_no()%>" />
			<div class="order-detail-wrapper">
				<!-- 주문 정보 요약 -->
				<section class="detail-section order-info-summary">
					<div class="summary-item">
						<span class="label">주문 번호</span> <span class="value order-number"><%=order.getO_no()%></span>
					</div>
					<div class="summary-item">
						<span class="label">주문일자</span> <span class="value"> <%=new SimpleDateFormat("yyyy.MM.dd").format(order.getO_date())%>
						</span>
					</div>
					<div class="summary-item">
						<span class="label">주문 상태</span> <span
							class="value order-status status-shipping">배송 완료</span>
					</div>
				</section>

<<<<<<< HEAD
=======
                <!-- 주문 상품 정보 -->
                <section class="detail-section product-list">
                    <h3 class="section-title">주문 상품 정보</h3>
                    <%
                        int tot_price=0;
                        for(OrderItem orderItem:order.getOrderItemList()) {
                            tot_price+=orderItem.getOi_qty()*orderItem.getProduct().getP_price();
                    %>
                    <div class="product-item">
<!-- 
                        <img src="<%=request.getContextPath()%>/images/<%=orderItem.getProduct().getP_image()%>" alt="<%=orderItem.getProduct().getP_name()%>" class="product-img" />
 -->
                        <img src="images/<%=orderItem.getProduct().getP_image()%>" alt="<%=orderItem.getProduct().getP_name()%>" class="product-img" />
                        
                        <div class="product-details-text">
                            <h4><a href="product_detail.jsp?p_no=<%=orderItem.getProduct().getP_no()%>"><%=orderItem.getProduct().getP_name()%></a></h4>
                            <p class="product-qty-price">
                                수량: <%=orderItem.getOi_qty()%>개 / 가격: <%=new DecimalFormat("#,###").format(orderItem.getOi_qty()*orderItem.getProduct().getP_price())%>원
                            </p>
                        </div>
                    </div>
                    <% } %>
                </section>
>>>>>>> branch 'master' of https://github.com/2025-07-JAVA-DEVELOPER-162/team_project_shopping.git

				<!-- 주문 상품 정보 -->
				<section class="detail-section product-list">
					<h3 class="section-title">주문 상품 정보</h3>
					<%
					int tot_price = 0;
					for (OrderItem orderItem : order.getOrderItemList()) {
						tot_price += orderItem.getOi_qty() * orderItem.getProduct().getP_price();
					%>
					<div class="product-item">
						<img
							src="<%=request.getContextPath()%>/images/<%=orderItem.getProduct().getP_image()%>"
							alt="<%=orderItem.getProduct().getP_name()%>" class="product-img"
							onerror="this.src='<%=request.getContextPath()%>/images/no-image.png'">
						<div class="product-details-text">
							<h4>
								<a
									href="product_detail.jsp?p_no=<%=orderItem.getProduct().getP_no()%>"><%=orderItem.getProduct().getP_name()%></a>
							</h4>
							<p class="product-qty-price">
								수량:
								<%=orderItem.getOi_qty()%>개 / 가격:
								<%=new DecimalFormat("#,###").format(orderItem.getOi_qty() * orderItem.getProduct().getP_price())%>원
							</p>
						</div>
					</div>
					<%
					}
					%>
				</section>

        
				<!-- 배송 정보 -->
				<section class="detail-section shipping-info">
					<h3 class="section-title">배송 정보</h3>
					<div class="info-row">
						<span class="label">받는 사람</span> <span class="value"><%=order.getUserid()%></span>
					</div>
					<div class="info-row address-row">
						<span class="label">주소</span> <span class="value"><%=order.getO_address()%></span>
					</div>
				</section>

				<!-- 결제 정보 -->
				<section class="detail-section payment-info">
					<h3 class="section-title">결제 정보</h3>
					<div class="info-row">
						<span class="label">총 상품 금액</span> <span class="value"><%=new DecimalFormat("#,###").format(tot_price)%>
							원</span>
					</div>
				</section>

				<!-- 삭제 버튼 -->
				<div class="order-buttons">
					<form name="f" method="post" action="order_delete_action.jsp"
						style="display: inline;">
						<input type="hidden" name="o_no" value="<%=order.getO_no()%>" />
						<button type="submit" class="btn btn-delete">주문 삭제</button>
					</form>

					<a href="order_list.jsp" class="btn btn-secondary">주문 목록</a> <a
						href="product_list.jsp?Cg_no=1" class="btn btn-primary">계속
						쇼핑하기</a>
				</div>
	</main>
	<jsp:include page="footer.jsp" />
</body>
</html>
