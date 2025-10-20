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
    <style>
  body {
    color: white;
    background-color: #111; /* 배경이 어두운 다크모드일 경우 */
  }
  a {
    color: #66b3ff; /* 링크는 살짝 푸른색으로 */
  }
  .footer-buttons{
  margin: 0 0 100px;
  }
  
</style>
    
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
                    <td><img class="cart-img" src="images/<%=cart.getProduct().getP_image()%>" alt="Product Image"></td>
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

        <div class="totals">
            총 주문 금액: <%=new DecimalFormat("#,##0").format(tot_price)%> 원
        </div>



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