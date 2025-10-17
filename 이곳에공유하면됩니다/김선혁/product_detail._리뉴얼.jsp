<%@page import="com.itwill.shopping.product.Product"%>
<%@page import="com.itwill.shopping.product.ProductService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<%
String p_noStr = request.getParameter("p_no");
if (p_noStr == null || p_noStr.equals("")) {
   response.sendRedirect("product_list.jsp");
   return;
}
boolean isLogin = false;
if (session.getAttribute("sUserId") != null) {
   isLogin = true;
}

ProductService productService = new ProductService();
Product product = productService.productDetail(Integer.parseInt(p_noStr));
if (product == null) {
   out.println("<script>");
   out.println("alert('매진된상품입니다.');");
   out.println("location.href='product_list.jsp';");
   out.println("</script>");
   return;
}
%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<title>쇼핑몰</title>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

    <link rel="stylesheet" href="css/product_detail_style.css">
    <!-- 구글 폰트를 사용하면 좀 더 세련된 느낌을 줄 수 있어요! (선택사항) -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&family=Montserrat:wght@500;700&display=swap" rel="stylesheet">
     <link rel="stylesheet" href="css/main.css">
<script type="text/javascript">
   function add_cart(){
      if (<%=!isLogin%>) {
         alert('로그인 하세요');
         location.href = 'user_login_form.jsp';
         return false;
      }
      return true;
   }
   function add_cart_popup_window(){
      if (<%=!isLogin%>) {
         alert('로그인 하세요');
         location.href = 'user_login_form.jsp';
      } else {
         
         var left = Math.ceil(( window.screen.width)/5);
         var top = Math.ceil(( window.screen.height)/3); 
         console.log(left);
         console.log(top);
         var cartWin = window.open("about:blank","cartForm","width=260,height=130,top="+top+",left="+0+",location=no, directories=no, status=no, menubar=no, scrollbars=no,copyhistory=no");
         document.add_cart_form.action = 'cart_add_action_popup_window.jsp';
         document.add_cart_form.target = 'cartForm';
         document.add_cart_form.method = 'POST';
         document.add_cart_form.submit();
      }
   }
   /*
   제품상세보기에서주문
   */
   function order_create_form() {
      if (<%=!isLogin%>) {
         alert('로그인 하세요');
         location.href = 'user_login_form.jsp';
      } else {
         document.product_detail_form.p_qty.value =
         document.add_cart_form.cart_qty.options[document.add_cart_form.cart_qty.selectedIndex].text;
         document.product_detail_form.method = 'POST';
         document.product_detail_form.action = 'order_create_form.jsp';
         document.product_detail_form.submit();
      }
   }
   function productList() {
      location.href = 'product_list.jsp?Cg_no=1';
   }
   
</script>
</head>

<body>

<jsp:include page="header.jsp" />
  
	<form name="product_detail_form">
		<input type="hidden" name="p_no" value="<%=product.getP_no()%>">
		<input type="hidden" name="p_qty" value="1"> <input
			type="hidden" name="buyType" value="direct">
	</form>
    <main class="main-content">
        <div class="product-detail-wrapper">
            <div class="product-image-gallery">
                <div class="thumbnail-images">
                    <img src="https://via.placeholder.com/100x100/404040/F0F0F0?text=썸네일1" alt="썸네일 1" class="thumbnail active">
                </div>
            </div>

            <div class="product-info">
                <h2 class="product-name"><%=product.getP_name()%></h2>
                <div class="product-price">
                    <span class="discount-price"><%=product.getP_price()%></span>
                </div>

                <div class="product-options">
                    <div class="option-group">
                        <label for="color-select">색상:</label>
                        <select id="color-select">
                            <option value="black">블랙</option>
                            <option value="silver">실버</option>
                            <option value="gold">골드</option>
                        </select>
                    </div>
                    <form name="add_cart_form" method="post" onsubmit="return add_cart();" action="cart_add_action.jsp">                    
                    <div class="option-group">
                        <label for="quantity-input">수량:</label>
                  <select name="cart_qty">
                     <option value="1">1
                     <option value="2">2
                     <option value="3">3
                     <option value="4">4
                     <option value="5">5
                     <option value="6">6
                     <option value="7">7 
                     <option value="8">8
                     <option value="9">9
                     <option value="10">10
                  </select>                          
                    </div>
                </div>
                <div class="action-buttons">
                              <a href="javascript:add_cart_popup_window(this.parentElement);" title="장바구니담기[계속쇼핑팝업]">장바구니담기[계속쇼핑팝업]</a>
               <input type="hidden" name=p_no value="<%=product.getP_no()%>">               
                     <input type="button" value="주문하기[주문폼]"
                              onClick="order_create_form();">
                    <input type="button" value="상품리스트" onClick="productList();">
              
                </div>
                
            </form>
                <div class="product-description">
                    <h3>상품 상세 설명</h3>
                    <p><%=product.getP_desc()%> </p>
                </div>
            </div>
        </div>
        
        <!-- 리뷰 작성 영역 -->
	<section class="review-section">
    <h3>📝 상품 리뷰 작성</h3>
    <form action="review_insert_action.jsp" method="post" class="review-form">
        <input type="hidden" name="p_no" value="<%=product.getP_no()%>">
        
        <div class="form-group">
            <label for="re_name">이름</label>
            <input type="text" name="re_name" id="re_name" required>
        </div>
        
        <div class="form-group">
            <label for="re_content">내용</label>
            <textarea name="re_content" id="re_content" rows="3" required></textarea>
        </div>
        
        <div class="form-group">
            <label for="re_rating">별점</label>
            <select name="re_rating" id="re_rating">
                <option value="5">⭐️⭐️⭐️⭐️⭐️ (5)</option>
                <option value="4">⭐️⭐️⭐️⭐️ (4)</option>
                <option value="3">⭐️⭐️⭐️ (3)</option>
                <option value="2">⭐️⭐️ (2)</option>
                <option value="1">⭐️ (1)</option>
            </select>
        </div>

        <div class="form-group">
            <button type="submit" class="btn">리뷰 등록</button>
        </div>
    </form>
</section>
        
    </main>

 <jsp:include page="footer.jsp" />
</body>
</html>