<%@page import="java.util.List"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.itwill.shopping.order.Order"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.itwill.shopping.order.OrderService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ include file="login_check.jsp"%>
<%
OrderService orderService = new OrderService();
//List<Order> orderList = orderService.orderList(sUserId);
List<Order> orderList = orderService.orderWithOrderItemList(sUserId);
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>쇼핑몰 관리</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link rel="stylesheet" href="css/order_list_style.css">
    <!-- 구글 폰트를 사용하면 좀 더 세련된 느낌을 줄 수 있어요! (선택사항) -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Montserrat:wght@500;700&display=swap" rel="stylesheet">
 
<style type="text/css" media="screen"></style>
<link rel="stylesheet" href="css/main.css">
<link rel="stylesheet" href="css/order_list_style.css">



<script type="text/javascript">
	function order_delete_all_action(){
		document.order_delete_all_form.action='order_delete_all_action.jsp';
		document.order_delete_all_form.method='POST';
		document.order_delete_all_form.submit();
	}
	
	function order_delete_checked_action(){
	    // 체크된 체크박스만 선택
	    const checkedBoxes = document.querySelectorAll('input.order-checkbox:checked');
	    // 체크된 값들을 수집
	    const selectedValues = Array.from(checkedBoxes).map(cb => cb.value);
	    
	    if (selectedValues.length === 0) {
	      alert('삭제할 항목을 하나 이상 선택해주세요.');
	      return;
	    }
	    else{
	    	for(var i=0; i<selectedValues.length; i++){
	    		document.order_delete_checked_form.innerHTML = document.order_delete_checked_form.innerHTML + "<input type='hidden' name='o_no' id='o_no' value='" +selectedValues[i]+"'>";
	    	}
			document.order_delete_checked_form.action='order_delete_checked_action.jsp';
			document.order_delete_checked_form.method='POST';
			document.order_delete_checked_form.submit();
	    	
	    }
	}
</script>
</head>
<body>
<jsp:include page="header.jsp" />

    <main class="main-content">
        <h2 class="page-title">주문 내역</h2>
            <!-- 주문 전체삭제 버튼 -->
            <!-- 
    <div class="order-delete-all-wrapper" style="text-align: right; margin-bottom: 1.5rem;">
    		<form name="order_delete_checked_form" style="margin: 0">
    		</form>
    		<button type="submit" class="btn-delete-checked" onClick="javaScript:order_delete_checked_action();">선택 주문 삭제</button>
    		<form name="order_delete_all_form" style="margin: 0"></form>
            <button type="submit" class="btn-delete-all" onClick="javaScript:order_delete_all_action();">전체 주문 삭제</button>

    </div>
    -->
            <div class="order-delete-buttons">
            <form name="order_delete_checked_form">
                <button type="button" class="btn-delete-all" onclick="order_delete_checked_action();">선택 주문 삭제
                </button>
            </form>
            <form name="order_delete_all_form">
                <button type="button" class="btn-delete-all" onclick="order_delete_all_action();">전체 주문 삭제</button>
            </form>
        </div>
		<form name="f" method="post">
        <div class="order-list-container">
<%
int i=0;
	
for (Order order : orderList) {
%>
            <!-- 주문 카드 1 -->
            <div class="order-card">         	
                <div class="order-header">
                	<input type="checkbox" class="order-checkbox" value="<%=order.getO_no()%>" /> <!-- 주문번호 10 -->
                    <span class="order-number">주문번호: <%=order.getO_no()%></span>
                    <span class="order-date"><%=new SimpleDateFormat("yyyy/MM/dd").format(order.getO_date())%> 주문</span>
                </div>
                <div class="order-details-summary">
                    <img src="images/<%=orderList.get(i).getOrderItemList().getFirst().getProduct().getP_image()%>" alt="<%=orderList.get(i).getOrderItemList().getFirst().getProduct().getP_name()%>" >
                    <div class="product-summary-text">
                        <h4><%=order.getO_desc()%></h4>
                        <p class="order-total-price">총 <%=new DecimalFormat("#,###").format(order.getO_price())%>원</p>
                    </div>
                    <div class="order-status-actions">
                        <span class="order-status status-shipping">주문완료</span>
                        <div class="btn-detail-view" ><a href="review_insert_form.jsp?o_no=<%=order.getO_no()%>">리뷰작성</a></div>
                        <div class="btn-detail-view" ><a href="order_detail.jsp?o_no=<%=order.getO_no()%>">주문 상세 보기</a></div>
                    </div>
                </div>
            </div>

<%
i++;
}
%>     

			</form>
<%
	if(orderList==null || orderList.size()==0){
%>
            <!-- 주문 내역이 없을 경우 메시지 -->
            <div class="no-orders" style="display: block;">
                <p>아직 주문 내역이 없습니다. 새로운 아이템을 발견해보세요!</p>
                <a href="product_list.jsp?Cg_no=1" class="btn-shop-now">쇼핑하러 가기</a>
            </div>
<%		
	}
%>        

        </div>
    </main>
<jsp:include page="footer.jsp" />
</body>
</html>