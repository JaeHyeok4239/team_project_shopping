<%@page import="org.eclipse.jdt.internal.compiler.env.IBinaryNestedType"%>
<%@page import="java.util.Set"%>
<%@page import="java.util.Map"%>
<%@page import="com.itwill.shopping.order.Order"%>
<%@page import="com.itwill.shopping.order.OrderItem"%>
<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@page import="com.itwill.shopping.user.UserService"%>
<%@page import="com.itwill.shopping.cart.CartService"%>
<%@page import="com.itwill.shopping.cart.Cart"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="login_check.jspf"%>
<%
/*
if (request.getMethod().equalsIgnoreCase("GET")) {
	response.sendRedirect("product_list.jsp");
	return;
}
*/
String buyType = request.getParameter("buyType");
if (buyType == null){
	response.sendRedirect("product_list.jsp");
	return;
}

CartService cartService = new CartService();
UserService userService = new UserService();
ProductService productService = new ProductService();

int tot_price = 0;
int oi_tot_count = 0;
String[] cart_noStr_array = new String[]{};
Order order = new Order();
User loginUser=userService.findUser(sUserId);

if (buyType.equals("cart")) {
	/*
	카트테이블에있는 모든제품을 주문하기
	*/
	List<Cart> cartItemList = new ArrayList<Cart>();
	cartItemList = cartService.getCartItemByUserId(sUserId);
	for (Cart cart : cartItemList) {
		order.getOrderItemList().add(new OrderItem(0, cart.getC_qty(), 0, cart.getProduct()));
		tot_price += cart.getC_qty() * cart.getProduct().getP_price();
		oi_tot_count += cart.getC_qty();
	}
} else if (buyType.equals("cart_select")) {
	/*
	카트보기에서 선택된 제품을 주문하기
	*/
	cart_noStr_array = request.getParameterValues("cart_no");
	if(cart_noStr_array==null){
		response.sendRedirect("product_list.jsp");
		return;
	}

	for (String cart_noStr : cart_noStr_array) {
		int cart_no=Integer.parseInt(cart_noStr);
		Cart cart=cartService.getCartItemByCartNo(cart_no);
		Product product=cart.getProduct();
		
		order.getOrderItemList().add(new OrderItem(0, cart.getC_qty(), 0, product));
		tot_price += cart.getC_qty() * product.getP_price();
		oi_tot_count += cart.getC_qty();
		
	}

} else if (buyType.equals("direct")) {
	/*
	상품에서에서 직접제품을 주문하기
	*/
	String p_noStr = request.getParameter("p_no");
	String p_qtyStr = request.getParameter("p_qty");
	if (p_noStr == null || p_qtyStr == null){
		response.sendRedirect("product_list.jsp");
		return;
	}
	
	Product product = productService.productDetail(Integer.parseInt(p_noStr));
	order.getOrderItemList().add(new OrderItem(0, Integer.parseInt(p_qtyStr), 0, product));
	tot_price = order.getOrderItemList().get(0).getOi_qty() * order.getOrderItemList().get(0).getProduct().getP_price();
	oi_tot_count += order.getOrderItemList().get(0).getOi_qty();

}

String o_desc = order.getOrderItemList().get(0).getProduct().getP_name() + "외 " + (oi_tot_count - 1) + " 개";
order.setUserid(sUserId);
order.setO_price(tot_price);
order.setO_desc(o_desc);


/**********************세션에 주문데이타담기***************************/
session.setAttribute("order", order);
/*********************************************************************/
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>쇼핑몰 관리</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="css/order_style.css">
    <!-- 구글 폰트를 사용하면 좀 더 세련된 느낌을 줄 수 있어요! (선택사항) -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Montserrat:wght@500;700&display=swap" rel="stylesheet">
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script>
    //본 예제에서는 도로명 주소 표기 방식에 대한 법령에 따라, 내려오는 데이터를 조합하여 올바른 주소를 구성하는 방법을 설명합니다.
    function sample4_execDaumPostcode() {
        new daum.Postcode({
            oncomplete: function(data) {
    			console.log(data);
    			console.log(data.address);
    			
    			document.order_create_form.address1.value=data.address;
    			
            }
        }).open();
    }
</script>
<script type="text/javascript">
	/*
	 * 주문
	 */
	function order_create_form_submit() {
		if(document.order_create_form.address1.value==''){
			alert("배송지를 입력해주세요");
			document.order_create_form.address1.focus();
			return;
		}
		document.order_create_form.address.value = document.order_create_form.address1.value + document.order_create_form.address2.value;
		document.order_create_form.method = 'POST';
		document.order_create_form.action = 'order_create_action.jsp';
		document.order_create_form.submit();
	}
</script>
</head>
<body>
    <main class="main-content">
        <h2 class="page-title">주문/결제</h2>

        <form class="order-form" name="order_create_form">
			<input type="hidden" name="buyType" value="<%=buyType%>">
			<input type="hidden" name="address">
			<%for(String cart_no:cart_noStr_array){ %>
				<input type="hidden" name="cart_no" value="<%=cart_no%>">
			<% }%>        
            <section class="order-section product-summary">
                <h3 class="section-title">주문 상품</h3>
<%
for (OrderItem orderItem : order.getOrderItemList()) {
%>                
                <div class="product-item">
                    <img src="images/링크버드 스피커.png" alt="링크버드 스피커">
                    <div class="product-info-text">
                        <h4><a href='product_detail.jsp?p_no=<%=orderItem.getProduct().getP_no()%>'><%=orderItem.getProduct().getP_name()%></a></h4>
                        <p>수량: <%=orderItem.getOi_qty()%>개</p>
                        <p class="price"><%=new DecimalFormat("#,###").format(orderItem.getOi_qty() * orderItem.getProduct().getP_price())%>원</p>
                    </div>
                </div>
<%
}
%>
                <div class="product-total">
                    <span>총 상품 금액</span>
                    <span class="total-price"><%=new DecimalFormat("#,###").format(order.getO_price())%>원</span>
                </div>
            </section>

            <section class="order-section orderer-info">
                <h3 class="section-title">주문자 정보</h3>
                <div class="input-group">
                    <label for="orderer-name">이름</label>
                    <input type="text" id="orderer-name" name="orderer-name" value="<%=sUserId %>" readonly>
                </div>
                <div class="input-group">
                    <label for="orderer-phone">연락처</label>
                    <input type="tel" id="orderer-phone" name="orderer-phone" value="<%=loginUser.getPhone_no() %>" readonly>
                </div>
            </section>

            <section class="order-section shipping-info">
                <h3 class="section-title">배송 정보</h3>
                <div class="input-group address-group">
                    <label for="zip-code">주소</label>
                    <!-- 
                    <input type="text" id="zip-code" name="zip-code" placeholder="우편번호" required>
                    -->
                    <button type="button" class="btn-zip-search" onclick="sample4_execDaumPostcode()">우편번호 찾기</button>
                    <input type="text" id="address1" name="address1" placeholder="기본 주소" required>
                    <input type="text" id="address2" name="address2" placeholder="상세 주소 (건물명, 동/호수 등)" required>
                </div>
            </section>
            <button type="submit" class="order-submit-button" onClick="javascript:order_create_form_submit();" "><%=new DecimalFormat("#,###").format(order.getO_price())%>원 결제하기</button>
        </form>
    </main>

    <footer class="main-footer">
        <p>&copy; 2025 DARK SHOP. All rights reserved.</p>
    </footer>
</body>
</html>