<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.cart.Cart"%>
<%@page import="com.itwill.shopping.cart.CartService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="login_check.jsp" %>

<%
    CartService cartService = new CartService();
    List<Cart> cartList = cartService.getCartItemByUserId(sUserId);
    int tot_price = 0; // 선언 한 번만
%>

<!DOCTYPE html>
<html>
<head>
    <title>다크모드 쇼핑몰 - 장바구니</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/dark-cart.css" />
    <script type="text/javascript">
        function cart_delete_action() {
            document.cart_delete_form.method = 'POST';
            document.cart_delete_form.action = 'cart_delete_action.jsp';
            document.cart_delete_form.submit();
        }

        function cart_view_form_order_submit() {
            document.cart_view_form.method = 'POST';
            document.cart_view_form.buyType.value = 'cart';
            document.cart_view_form.action = 'order_create_form.jsp';
            document.cart_view_form.submit();
        }
    </script>
    <link rel="stylesheet" href="css/main.css">
</head>
<body>

<jsp:include page="header.jsp" />
    <form name="cart_delete_form" style="display:none;"></form>
    <form name="cart_view_form" style="display:none;">
        <input type="hidden" name="buyType">
    </form>

    <div id="container">
        <h2>🛒 장바구니</h2>

        <table class="cart-table">
            <thead>
                <tr>
                    <th>이미지</th>
                    <th>상품명</th>
                    <th>수량</th>
                    <th>가격</th>
                    <th>비고</th>
                </tr>
            </thead>
            <tbody>
            <% 
                for (Cart cart : cartList) {
                    int itemPrice = cart.getProduct().getP_price() * cart.getC_qty();
                    tot_price += itemPrice;
            %>
                <tr>
                    <td><img class="cart-img" src="image/<%=cart.getProduct().getP_image()%>" alt="Product Image"></td>
                    <td class="cart-item-name">
                        <a href="product_detail.jsp?p_no=<%=cart.getProduct().getP_no()%>"><%=cart.getProduct().getP_name()%></a>
                    </td>
                   <td>
   					 <form action="cart_update_item_action.jsp" method="post" class="qty-form">
      				  <input type="hidden" name="cart_no" value="<%=cart.getC_no()%>">
       				 <button type="submit" name="cart_qty" value="<%=cart.getC_qty() - 1 %>" class="qty-btn">-</button>
      				  <span class="qty-value"><%=cart.getC_qty()%></span>
       				 <button type="submit" name="cart_qty" value="<%=cart.getC_qty() + 1 %>" class="qty-btn">+</button>
    				</form>
				</td>

                    <td><%=new DecimalFormat("#,##0").format(itemPrice)%> 원</td>
                    <td>
                        <form action="cart_delete_item_action.jsp" method="post" style="margin:0;">
                            <input type="hidden" name="cart_no" value="<%=cart.getC_no()%>">
                            <input type="submit" value="삭제" class="btn btn-outline">
                        </form>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>




  <main class="wrap">
    <!-- 페이지 헤더 -->
    <section class="page-head">
      <div>
        <h2 class="title">장바구니</h2>
        <p class="subtitle">주문 전 담아둔 상품을 확인하세요.</p>
      </div>
      <div class="actions">
        <a href="product_list.jsp" class="btn btn-outline">계속 구경하기</a>
        <button type="button" class="btn btn-primary" onclick="submitOrder()">주문하기</button>
        <button type="button" class="btn btn-danger" onclick="clearCart()">비우기</button>
      </div>
    </section>






        <div class="totals">
            총 주문 금액: <%=new DecimalFormat("#,##0").format(tot_price)%> 원
        </div>


			<!-- include_content.jsp start-->
			<div id="content">
				<table border=0 cellpadding=0 cellspacing=0>
					<tr>
						<td><br />
							<table style="padding-left: 10px" border=0 cellpadding=0
								cellspacing=0>
								<tr>
									<td height="22">&nbsp;&nbsp;<b>쇼핑몰 - 장바구니 보기</b></td>
								</tr>
							</table> 
							<!--form-->
							<!-- 
							<form name="f" method="post">
							 -->
							<div id='f'>
							<table  align=center  width=80% border="0" cellpadding="0" cellspacing="1"  bgcolor="BBBBBB">
									<tr>
										<td width=60 height=25  align="center" bgcolor="E6ECDE" class=t1><font
											 >선택</font></td>
										<td width=40 height=25 align="center" bgcolor="E6ECDE" class=t1><font
											 >이미지</font></td>
										<td width=210 height=25 align="center" bgcolor="E6ECDE" class=t1><font
											 >강아지 이름</font></td>
										<td width=112 height=25 align="center" bgcolor="E6ECDE" class=t1><font
											 >수 량</font></td>	 
										<td width=146 height=25 align="center" bgcolor="E6ECDE" class=t1><font
											 >가 격</font></td>
										<td width=50 height=25 align="center" bgcolor="E6ECDE" class=t1><font
											 >비 고</font></td>
									</tr>
									
									<!-- cart item start -->
									<%
									//int tot_price=0;
									for(Cart cart:cartList){ 
									tot_price+=cart.getProduct().getP_price()*cart.getC_qty();
									%>
									<tr>
										<td width=60 height=26 align=center bgcolor="ffffff" class=t1></td>
										<td width=40 height=26 align=center bgcolor="ffffff" class=t1><img src='image/<%=cart.getProduct().getP_image()%>' width="34" height="28"/></td>
										<td width=210 height=26 align=center bgcolor="ffffff" class=t1><a href='product_detail.jsp?p_no=<%=cart.getProduct().getP_no()%>'><%=cart.getProduct().getP_name() %></a></td>
										<td width=112 height=26 align=center bgcolor="ffffff" class=t1><%=cart.getC_qty()%></td>
										<td width=146 height=26 align=center bgcolor="ffffff" class=t1><%=new DecimalFormat("#,##0").format(cart.getProduct().getP_price()*cart.getC_qty()) %></td>
										<td width=50 height=26 align=center bgcolor="ffffff" class=t1>
											<form action="cart_delete_item_action.jsp" method="post">
												<input type="hidden" name="cart_no" value="<%=cart.getC_no()%>">
												<input type="submit" value="삭제">
											</form>
										</td>
									</tr>
									<%}%>
									<!-- cart item end -->
									<tr>
										<td width=640 colspan=6 height=26 class=t1 bgcolor="ffffff">
											<p align=right>
												<br/>
												<span id="tot_order_price" style="color: red">총주문금액 : <%=new DecimalFormat("#,##0").format(tot_price)%>원</span>
											</p>
										</td>
									</tr>
								</table>
							</div>
							<!-- 
							</form> 
							 -->
							<br />
							<table style="padding-left: 10px" border="0" cellpadding="0" cellspacing="1" width="590">
								<tr>
									<td align=center>&nbsp;&nbsp;
									
									<a href="product_list.jsp" class=m1>계속 구경하기</a>&nbsp;&nbsp;
									<%if(cartList.size()>=1){ %>
									<a href="javascript:cart_view_form_order_submit();" class=m1>총 <span style="font-weight: bold;" id="cart_item_select_count"><%=cartList.size() %></span>개 주문하기[주문폼]</a>
									<a href="javascript:cart_delete_action();" class=m1>장바구니 비우기</a>&nbsp;&nbsp;
									<%} %>
									</td>
								</tr>
							</table></td>
					</tr>
				</table>
			</div>
			<!-- include_content.jsp end-->
			<!-- content end -->
		</div>
		<!--wrapper end-->
		<div id="footer">


        <div class="footer-buttons">
            <a href="product_list.jsp?Cg_no=1" class="btn btn-outline">계속 쇼핑하기</a>
            <% if (cartList.size() > 0) { %>
                <a href="javascript:cart_view_form_order_submit();" class="btn">총 <%=cartList.size()%>개 주문하기</a>
                <a href="javascript:cart_delete_action();" class="btn btn-outline">장바구니 비우기</a>
            <% } %>
        </div>
    </div>
    <jsp:include page="footer.jsp" />
</body>
</html>